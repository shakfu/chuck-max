#include "globalset.h"

#include "chuck_globals.h"

namespace {

struct Check {
    std::string name;
    const char* sent;
    globalset_warn_fn warn;
    void* ctx;
};

void on_list(const std::vector<Chuck_Globals_TypeValue>& list, void* data)
{
    Check* c = (Check*)data;
    std::string declared = globalset_mismatch(list, c->name.c_str(), c->sent);
    if (!declared.empty()) {
        c->warn(c->ctx, c->name.c_str(), c->sent, declared.c_str());
    }
    delete c;
}

} // namespace

std::string globalset_mismatch(const std::vector<Chuck_Globals_TypeValue>& list,
                               const char* name, const char* sent)
{
    // a set of the wrong type leaves a stray container, and the list cannot
    // tell it from a declared one. so the check runs before the set, and an
    // entry of the sent type, declared or stray, means no warning: a correct
    // set never warns, and a repeated wrong one warns only the first time
    std::string other;
    for (const Chuck_Globals_TypeValue& v : list) {
        if (v.name != name) {
            continue;
        }
        if (v.type == sent) {
            return "";
        }
        if (other.empty()) {
            other = v.type;
        }
    }
    return other;
}

bool globalset_check(Chuck_Globals_Manager* gm, const char* name,
                     const char* sent, globalset_warn_fn warn, void* ctx)
{
    return gm->getAllGlobalVariables(on_list, new Check{name, sent, warn, ctx});
}
