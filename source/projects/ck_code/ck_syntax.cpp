// SPDX-License-Identifier: MIT
/* ck_syntax.cpp -- see ck_syntax.h. */

#include "ck_syntax.h"

#include "mxcode/core/palette.h"

#include <tree_sitter/api.h>

#include <algorithm>
#include <cstring>
#include <vector>

extern "C" const TSLanguage *tree_sitter_chuck(void);

using namespace mxc;

namespace ckc {

/* `@special` follows `@builtin`: `me` is also a special_literal_value. A
 * call's callee is its first named child; later identifiers are arguments. */
static const char kHighlightQuery[] = R"scm(
(class_identifier) @type
(primitive_type) @type
(reference_type) @type

(function_definition name: (variable_identifier) @function)
(method_definition name: (variable_identifier) @function)
(function_call . (variable_identifier) @function)
(function_call . (member_identifier (variable_identifier) @function .))

[(global_unit_generator) (special_literal_value) (boolean_literal_value) (duration_identifier)] @builtin
["me" "this" "super"] @special

[(int) (float) (hexidecimal)] @number
[(string) (character)] @string
(escape_character) @escape
[(line_comment) (block_comment)] @comment

["@import" "@doc" "@operator" "@construct" "@destruct"] @meta

[(chuck_operator) (operator)] @operator
["::" "!" "~" "++" "--" "?" ":"] @operator
["(" ")" "[" "]" "{" "}" "#(" "%(" "@(" "<<<" ">>>"] @bracket

["break" "class" "const" "continue" "do" "else" "extends" "for" "fun" "function"
 "global" "if" "implements" "interface" "new" "private" "protected" "public" "pure"
 "repeat" "return" "spork" "static" "switch" "until" "while"] @keyword
)scm";

CkSyntax::CkSyntax() : TsSyntax(tree_sitter_chuck(), kHighlightQuery) {}

static bool is_open(char c) { return c == '(' || c == '[' || c == '{'; }

static char partner_of(char c) {
	switch (c) {
	case '(': return ')';
	case '[': return ']';
	case '{': return '}';
	case ')': return '(';
	case ']': return '[';
	case '}': return '{';
	}
	return 0;
}

char CkSyntax::bracket_char(const char *t) const {
	if (t && std::strlen(t) == 2 && (t[0] == '#' || t[0] == '%' || t[0] == '@') && t[1] == '(')
		return '(';
	return TsSyntax::bracket_char(t);
}

int CkSyntax::indent_at(int caret, int tab) const {
	caret = std::max(0, std::min(caret, (int)mText.size()));
	const int line = line_of(caret);
	const int ls = line_start(line);
	const int own = std::min(line_indent(line), caret - ls);
	if (own == caret - ls || !tree())
		return own; /* blank up to the caret: keep the indentation */

	const TSNode root = ts_tree_root_node(tree());
	for (TSNode n = ts_node_descendant_for_byte_range(root, (uint32_t)caret, (uint32_t)caret); !ts_node_is_null(n);
		 n = ts_node_parent(n)) {
		const char *t = ts_node_type(n);
		if ((!std::strcmp(t, "string") || !std::strcmp(t, "block_comment")) && (int)ts_node_start_byte(n) < caret &&
			caret < (int)ts_node_end_byte(n))
			return own;
	}

	struct Open {
		char c;
		int row;
		int follow; /* column of the first leaf after it on its row, -1 = none */
	};
	std::vector<Open> stack;
	TSTreeCursor cur = ts_tree_cursor_new(root);
	bool done = false;
	while (!done) {
		const TSNode n = ts_tree_cursor_current_node(&cur);
		if ((int)ts_node_start_byte(n) >= caret)
			break;
		if (ts_node_child_count(n) > 0 && ts_tree_cursor_goto_first_child(&cur))
			continue;
		/* a leaf */
		const int a = (int)ts_node_start_byte(n), b = (int)ts_node_end_byte(n);
		const char *t = ts_node_type(n);
		if (b <= caret && b > a && !is_comment(t)) {
			const TSPoint p = ts_node_start_point(n);
			if (!stack.empty() && stack.back().follow < 0 && stack.back().row == (int)p.row)
				stack.back().follow = (int)p.column;
			const char c = ts_node_is_named(n) ? 0 : bracket_char(t);
			if (is_open(c))
				stack.push_back(Open{c, (int)p.row, -1});
			else if (c && !stack.empty() && stack.back().c == partner_of(c))
				stack.pop_back();
		}
		while (!ts_tree_cursor_goto_next_sibling(&cur)) {
			if (!ts_tree_cursor_goto_parent(&cur)) {
				done = true;
				break;
			}
		}
	}
	ts_tree_cursor_delete(&cur);

	if (stack.empty())
		return line_indent(line);
	const Open &o = stack.back();
	if (o.c == '{' || o.follow < 0)
		return line_indent(o.row) + tab;
	return o.follow; /* align with the first argument after `(` or `[` */
}

int CkSyntax::reindent_at(int caret, int) const {
	if (caret <= 0 || caret > (int)mText.size())
		return -1;
	const char c = mText[(size_t)caret - 1];
	if (c != ')' && c != ']' && c != '}')
		return -1;
	const int line = line_of(caret - 1);
	const int cur = line_indent(line);
	if (line_start(line) + cur != caret - 1)
		return -1; /* the closer is not the first thing on the line */
	const BracketMatch m = match_bracket(caret);
	if (!m.valid())
		return -1;
	const int want = line_indent(line_of(m.first));
	return want != cur ? want : -1;
}

} // namespace ckc
