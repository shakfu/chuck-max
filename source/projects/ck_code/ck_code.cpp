// SPDX-License-Identifier: MIT
/* ck_code.cpp -- the editor for [chuck~] on mxcode. Code goes out as
 * `addcode <name> <code>` or `replacecode <id> <name> <code>`; chuck~'s reply
 * outlet, wired back into the inlet, reports the shreds this box owns. */

#include "mxcode/core/paths.h"
#include "mxcode/max/mxcode.h"

#include "ck_syntax.h"
#include "shreds.h"

using namespace mxc;
using namespace ckc;

struct t_ck_code {
	t_mxcode base;
	t_symbol *shredname;
};

namespace {

enum Action { ActAdd = 0, ActReplace = 1 };

class Ck : public Language {
  public:
	explicit Ck(t_mxcode *x) : Language(x) { px()->shredname = gensym(""); }

	Syntax &syntax() override { return mSyn; }

	/* The common keys add a shred (Language::key). Cmd-\ replaces the latest
	 * shred with the document, Cmd-Backspace removes it. */
	bool key(long keycode, bool cmd, bool shift, bool alt) override {
		if (cmd && keycode == '\\') {
			evaluate(x, EvalModeDocument, ActReplace);
			return true;
		}
		if (cmd && keycode == JKEY_BACKSPACE) {
			remove();
			return true;
		}
		return Language::key(keycode, cmd, shift, alt);
	}

	void emit(const std::string &code, const EvalSpan &, EvalMode, int action) override {
		t_atom av[3];
		t_symbol *name = gensym(mShreds.name().c_str()), *sc = gensym(code.c_str());
		if (action == ActReplace && mShreds.latest()) {
			atom_setlong(av, mShreds.latest());
			atom_setsym(av + 1, name);
			atom_setsym(av + 2, sc);
			outlet_anything((t_outlet *)x->outlet, gensym("replacecode"), 3, av);
		} else {
			atom_setsym(av, name);
			atom_setsym(av + 1, sc);
			outlet_anything((t_outlet *)x->outlet, gensym("addcode"), 2, av);
		}
	}

	void remove() {
		if (!mShreds.latest()) {
			object_warn((t_object *)x, "no shred named %s to remove", mShreds.name().c_str());
			return;
		}
		t_atom a;
		atom_setlong(&a, mShreds.latest());
		outlet_anything((t_outlet *)x->outlet, gensym("remove"), 1, &a);
	}

	std::string title_right() override {
		const int n = mShreds.count();
		return n ? "chuck | " + std::to_string(n) + (n == 1 ? " shred" : " shreds") : "chuck";
	}
	std::string title_name() override { return mShreds.name(); }

	void on_ready() override { rename(); }
	void on_file_changed() override { rename(); }

	/* @shredname, else the file's name, else one unique to this box. A new
	 * name owns none of the old name's shreds. */
	void rename() {
		std::string n = unquote(sym_str(px()->shredname));
		if (n.empty())
			n = basename_of(resolve(x->file));
		if (n.empty())
			n = "untitled-" + std::to_string(x->st->id) + ".ck";
		mShreds.set_name(n);
		redraw(x);
	}

	/* shred add <id> <name> | remove <id> | dump [<id> <name> <elapsed>]... */
	void shred(long argc, t_atom *argv) {
		if (argc < 1 || atom_gettype(argv) != A_SYM)
			return;
		const std::string what = sym_str(atom_getsym(argv));
		const int before = mShreds.count();
		const long latest = mShreds.latest();
		if (what == "add" && argc >= 3)
			mShreds.added((long)atom_getlong(argv + 1), sym_str(atom_getsym(argv + 2)));
		else if (what == "remove" && argc >= 2)
			mShreds.removed((long)atom_getlong(argv + 1));
		else if (what == "dump") {
			std::vector<std::pair<long, std::string>> live;
			for (long i = 1; i + 1 < argc; i += 3)
				live.emplace_back((long)atom_getlong(argv + i), sym_str(atom_getsym(argv + i + 1)));
			mShreds.dump(live);
		}
		if (mShreds.count() != before || mShreds.latest() != latest)
			redraw(x);
	}

  private:
	t_ck_code *px() const { return (t_ck_code *)x; }

	CkSyntax mSyn;
	OwnedShreds mShreds;
};

Ck *lang(t_ck_code *x) { return static_cast<Ck *>(x->base.lang); }

} // namespace

static void ck_code_add(t_ck_code *x) { evaluate(&x->base, EvalModeDocument, ActAdd); }
static void ck_code_replace(t_ck_code *x) { evaluate(&x->base, EvalModeDocument, ActReplace); }
static void ck_code_remove(t_ck_code *x) { lang(x)->remove(); }
static void ck_code_shred(t_ck_code *x, t_symbol *, long argc, t_atom *argv) { lang(x)->shred(argc, argv); }

/* The rest of chuck~'s reply vocabulary arrives on the same cord. */
static void ck_code_ignore(t_ck_code *, t_symbol *, long, t_atom *) {}

static t_max_err shredname_set(t_ck_code *x, void *attr, long argc, t_atom *argv) {
	x->shredname = gensym(join_atoms(argc, argv).c_str());
	if (x->base.lang && x->base.st->ready)
		lang(x)->rename();
	return MAX_ERR_NONE;
}

static void init(t_class *c) {
	class_addmethod(c, (method)ck_code_add, "add", 0);
	class_addmethod(c, (method)ck_code_replace, "replace", 0);
	class_addmethod(c, (method)ck_code_remove, "remove", 0);
	class_addmethod(c, (method)ck_code_shred, "shred", A_GIMME, 0);
	for (const char *sel : {"val", "event", "global", "msg", "clockprobe"})
		class_addmethod(c, (method)ck_code_ignore, sel, A_GIMME, 0);

	CLASS_ATTR_SYM(c, "shredname", 0, t_ck_code, shredname);
	CLASS_ATTR_LABEL(c, "shredname", 0, "Shred Name");
	CLASS_ATTR_CATEGORY(c, "shredname", 0, "Behavior");
	CLASS_ATTR_ACCESSORS(c, "shredname", NULL, shredname_set);
	CLASS_ATTR_SAVE(c, "shredname", 0);
}

void ext_main(void *r) {
	Spec s;
	s.name = "ck_code";
	s.size = sizeof(t_ck_code);
	s.create = [](t_mxcode *x) -> Language * { return new Ck(x); };
	s.init = init;
	s.label = "chuck";
	s.ext = "ck";
	s.hint = "shift-ret line | cmd-ret block | cmd-shift-ret all\ncmd-\\ replace | cmd-bksp remove";
	s.inlet_assist = "chuck~ reply outlet (shred ownership), messages, attributes";
	s.outlet_assist = "addcode / replacecode / remove messages for chuck~";
	s.height = 200;
	s.color_attrs[RoleType] = "classcolor";
	s.color_attrs[RoleMeta] = "directivecolor";
	s.color_attrs[RoleSpecial] = "selfcolor";
	s.color_labels[RoleType] = "Class Color";
	s.color_labels[RoleMeta] = "Directive Color";
	s.color_labels[RoleSpecial] = "Self Color";
	register_class(s);
}
