// Type check for chuck~'s untyped global sets ('<name> <value>').
// ChucK keeps one map per global type, so a value set as float, int or string
// on a name declared with another type writes a second variable that no code
// reads, and the declared one keeps its value. No Max dependency, so
// source/projects/tests/bind_test.cpp can drive it.
//
// The type list is only readable on the thread that runs the VM, so the check
// is a request queued before the set and answered there.

#pragma once

#include <string>
#include <vector>

struct Chuck_Globals_Manager;
struct Chuck_Globals_TypeValue;

// called on the VM thread when `name` is declared `declared`, not `sent`
typedef void (*globalset_warn_fn)(void* ctx, const char* name,
                                  const char* sent, const char* declared);

// another type `name` has in `list`, or "" if it has `sent` or no entry
std::string globalset_mismatch(const std::vector<Chuck_Globals_TypeValue>& list,
                               const char* name, const char* sent);

// queue the check for a set of type `sent` ("int", "float" or "string") on
// `name`; call it before the set, so the VM answers before applying it
bool globalset_check(Chuck_Globals_Manager* gm, const char* name,
                     const char* sent, globalset_warn_fn warn, void* ctx);
