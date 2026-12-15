// Tap outlets for chuck~: ChucK records a global UGen's samples only while the
// UGen is buffered, and an unbuffered one reads as zeros. chuck~ sets the flag
// itself, so ChucK code needs no 'buffered' call. No Max dependency, so
// source/projects/tests/bind_test.cpp can drive it.

#pragma once

struct Chuck_Globals_Manager;

// mark global UGen `name` and each of its channels buffered, if it exists.
// call on the thread that runs the VM, before reading its samples; a UGen
// created after the tap is caught on a later call
void tapbuf_enable(Chuck_Globals_Manager* gm, const char* name);
