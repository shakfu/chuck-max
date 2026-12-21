// SPDX-License-Identifier: MIT
/* ck_syntax.h -- tree-sitter-chuck analysis for `ck_code`: highlighting from
 * a query, `#(` `%(` `@(` as brackets, bracket-driven indentation. Block
 * evaluation is TsSyntax's: every top-level item on the caret's rows.
 * No Max dependency. */

#pragma once

#include "mxcode/syntax/ts_syntax.h"

namespace ckc {

class CkSyntax : public mxc::TsSyntax {
  public:
	CkSyntax();

	/* Spaces for a new line at `caret`: one level inside `{`, aligned with
	 * the first argument after `(` or `[`. */
	int indent_at(int caret, int tabwidth) const override;

	/* A closer typed as the first character of its line takes its opener's
	 * line indentation. */
	int reindent_at(int caret, int tabwidth) const override;

  protected:
	char bracket_char(const char *type) const override;
};

} // namespace ckc
