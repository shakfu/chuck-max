# Changelog

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/) and [Commons Changelog](https://common-changelog.org). This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## Types of Changes

- Added: for new features.

- Changed: for changes in existing functionality.

- Deprecated: for soon-to-be removed features.

- Removed: for now removed features.

- Fixed: for any bug fixes.

- Security: in case of vulnerabilities.

---

## [Unreleased]

### Changed

- `ck_code` is rebuilt on [mx-code](https://github.com/shakfu/mx-code), a submodule at `source/thirdparty/mx-code`, which supplies the editor and the Max box; `ck_code` keeps the ChucK syntax rules and shred ownership. Its sources are a copy of `ck_code` in [mx-code-adapters](https://github.com/shakfu/mx-code-adapters). The grammar moved to `source/thirdparty/tree-sitter-chuck`.

- `ck_code` keys follow the mx-code editors: Cmd-Shift-Return adds the buffer (was Cmd-Return), Cmd-Return adds the block (was Shift-Return), Shift-Return adds the line, and Cmd-\ alone replaces (Cmd-Shift-Return no longer does).

- `ck_code` `@file` is found in the Max search path, and a file found at load wins over the text saved in the patcher.

### Added

- Added `shreds dump`, answered out the reply outlet as `shred dump <id> <name> <elapsed> ...`, one triple per shred, `<elapsed>` in seconds of VM time. The snapshot is taken on the audio thread between `run()` calls, or on the main thread while DSP is off. It lists at most 256 shreds and warns when more are running. An object whose perform routine is not called while DSP is on (for example, a disabled `poly~` voice) never answers.

- Added `addcode <name> <code>` and `replacecode <id> <name> <code>`: `add` and `replace` for code instead of a file. The shred is named `<name>` rather than `<compiled.code>`, so a patch can tell code shreds apart. `replacecode` keeps the id.

- Added `ck_code`, an in-patch ChucK editor box (`source/projects/ck_code/`). It highlights with a patched [tree-sitter-chuck](https://github.com/tymbalodeon/tree-sitter-chuck) grammar and sends `addcode`, `replacecode` and `remove` to `chuck~`: Cmd-Return adds the buffer or selection, Shift-Return the top-level item under the caret, Cmd-\ or Cmd-Shift-Return replaces this box's latest shred, Cmd-Backspace removes it. Shreds are named after `@shredname`, else the `@file` name, else `untitled-<n>.ck`. Connect `chuck~`'s reply outlet back to the box's inlet: it claims the shreds that carry its name, so boxes editing the same file share them. The editor core is vendored from `py_code` (`source/projects/ck_code/LICENSE.md`). On Windows, Ctrl stands in for Cmd; the clipboard is Win32 and the file panels are Max's own dialogs.

- Added `ck_shreds`, a box listing `chuck~`'s shreds: id, name, elapsed VM time and a remove button that sends `remove <id>`. Connect its outlet to `chuck~` and `chuck~`'s reply outlet to its inlet. It polls with `shreds dump` every `@interval` ms (default 1000, 0 = off) and updates on `shred add` and `shred remove` in between. Between dumps, the time column advances only while DSP is on, since VM time stops with it. `patchers/tests/test_ck_code.maxpat` wires two `ck_code` boxes and a `ck_shreds` to one `chuck~`.

### Changed

- `tap` marks the tapped global UGen and each of its channels buffered, so ChucK code no longer needs `1 => ugen.buffered`. Unbuffered, ChucK reports a successful read and returns zeros, which left the README's own tap example silent. The flag is set on the first audio block that finds the UGen, so a UGen created after `tap` is covered too. Existing `buffered` calls are harmless.

- `shred add <id>` is now `shred add <id> <name>`.

- The Windows job in `build.yml` runs `ck_code_tests` and `ck_shreds_tests` after the build; `make test` covers them on macOS.

### Fixed

- Fixed an untyped two-number message, `name 0 7`, writing the global array twice: once as `[0, 7]`, then element 0 as 7, giving `[7, 7]`. Every untyped list of numbers now sets the whole array, typed by its first element. An indexed write is `set int[i] name 0 7`, which a list could not express without ambiguity. A list starting with a symbol, other than `name key value`, is now an error rather than ignored.

- An untyped value sent to a global declared with another type now warns, once per name and type, naming the `set` form. ChucK keeps one map per type, so an int box wired to a float global wrote a second, unread int of the same name, and the float kept its value. The check is in `globalset.cpp`, which `bind_test` covers.

- Fixed `patchers/contrib/highharmonics2/fmenv.ck` hanging the VM when run before its globals were set: a 0 ms envelope and gap made its loop never advance time. It now sets audible defaults and waits at least 1 ms per note.

- `add` and `replace` sporked on the main thread through `process_msg`, so they could change the shreduler while the audio thread was computing it. The shred watcher then also wrote to the reply queue, which has one producer, from a second thread. `add` now uses a deferred spork and `replace` is queued, so both take effect on the next audio block.

- A replace reported `shred add <id>` for the new shred, then `shred remove <id>` for the old one under the same id, so a patch tracking ids dropped a live shred. The remove is no longer reported when the id belongs to a replacement.

## [0.3.0]

### Added

- Added a reply outlet: an additional non-signal outlet, rightmost, which reports data to the patch rather than only to the Max console
  - `val <name> <value...>` in response to `get`

  - `event <name>` while a `listen` is active

  - `shred add <id>` / `shred remove <id>` from a ChucK VM shred watcher

  - `global <name> <type>` in response to `globals`

  - Selectors always come from the object's own vocabulary and any ChucK name travels as an argument, so no global variable name can collide with a control message. Route with `route val event shred global`

  - The name precedes the type in `global <name> <type>` deliberately. Once a patch strips the selector with `route global`, the next atom becomes the new selector, and ChucK's `int` and `float` type names collide with Max's typed methods there, producing `bad arguments for message "int"`. ChucK variable names cannot be reserved words, so leading with the name avoids the collision

  - Replies are queued from the audio thread and flushed on the main thread; the queue drops rather than blocks when full

- Added host classes bound into every VM with `ChucK::bind()`: `Host.msg(name, ...)` to the reply outlet as `msg <name> <args...>` (bang, float, string and `float[]` overloads), `HostIn`/`HostMsg` for `msg <name> <args...>`, `HostBuffer`/`HostBufPlay` for `buffer~`, and `HostClock` for the Max transport (`source/docs/dev/bind.md`)
  - The names are host-neutral and shared with numchuck and pd-chuck, so one `.ck` file can run in each host that binds them

  - `Host.sendBang`, `Host.sendFloat`, `Host.sendSymbol` and `Host.sendList` send to every `[receive <name>]`, as in pd-chuck, without a patch cord or `[route msg]`; queued on the audio thread and delivered on the main thread, 256 calls per drain and 32 list elements (`examples/max/max_send_receive.ck`); receive names are shared by the whole Max process, unlike the reply outlet, and lists hold floats only (`patchers/tests/test_max_send_receive.maxpat`)

- Copied the `examples/max/max_*.ck` bind examples into `source/projects/examples/max/`, the copy `source/scripts/update.sh` restores examples from; without it the next update deleted them

- Added `source/scripts/patches/`, applied by `source/scripts/update.sh` after every update; it fixes upstream ConvRev's inverted `#include <thread>` guard, which breaks the build with the current Apple libc++

- Added `abort` message, which aborts a shred currently executing inside the VM
  - Unlike `remove`, this can break out of a shred looping without advancing time

  - Only has a target while the VM is inside a compute cycle, which is the situation it exists for; on an otherwise healthy patch it reports that there is nothing to abort

- Added multichannel tapping: `tap <outlet> <ugen> <nchannels>` assigns a multichannel global UGen across consecutive tap outlets, reading via `getGlobalUGenSamplesMulti()`
  - Each sub-channel needs its own `buffered` flag in ChucK, for example `1 => stereo.chan(0).buffered`, as the parent flag does not propagate

- Added `CHUCK_PARAM_OTF_PRINT_WARNINGS` to the `param` message tables, the only integer VM parameter that was missing

- Added `source/docs/logging.md`, documenting the console and outlet reporting channels, the `loglevel` conflation, and the selector namespacing rules

- Added an `advanced` tab to `help/chuck~.maxhelp` covering the current message set, alongside the previous help content which is now the `main` tab
  - Six sections: load and run, read globals, set globals, events, tap global UGens, and VM introspection

  - Demonstrates the data outlet with `route val event shred global` into four labelled prints, and the tap outlets with three scopes

  - `chuck~ 2 @ntap 3` leaves no outlet unconnected: the demo uses exactly one mono tap and one stereo pair

  - Message boxes feed a single `[s #0-to-chuck]` rather than each carrying its own patch cord to the object

  - Does not demonstrate `eval`, since ChucK code needs semicolons and a bare `;` in a Max message box means "send to a named receive"; the `main` tab covers this with the `ui_code.maxpat` bpatcher

- Note for maintainers: each help tab holds its own `chuck~`, so their send/receive names must not collide. An unscoped name such as `to-chuck` is global across all of Max, so every `chuck~` fed by a matching `[r to-chuck]` runs every message intended for any other, and their audio is heard together. The `main` tab still uses the unscoped name, as do `test_add`, `test_editor`, `test_global_vars`, `test_song` and `test_sync`. Note also that `#0` alone is not sufficient to separate two tabs: it expands per top-level patcher instance and subpatchers inherit the parent's value, so two tabs both using `#0-to-chuck` would collide again. Distinct names such as `#0-main-to-chuck` and `#0-adv-to-chuck` are needed

- Added `patchers/tests/test_chuck_tilde.maxpat` and `examples/test/help_features.ck` demonstrating the above
  - The demo file wires its globals to audible parameters rather than leaving them as inert values: `freq` drives the oscillator pitch and `levels[0]` its gain, so `set float freq 660.`, the `freq 550.` shorthand and `set float[i] levels 0 0.75` all produce an obvious change

  - Uses a saw oscillator for the mono voice and a panning triangle for the stereo pair, so the two are distinguishable by ear and the tap scopes show a readable waveform

- Added compile-time `printf` format checking to the logging helpers on GCC and Clang

### Changed

- Updated `chuck` to `1.5.5.9-dev (chai)`

- `make brew` and `make brew-lite` no longer enable `FluidSynth.chug`. They linked `libfluidsynth.a` from the Homebrew prefix, which Homebrew's `fluid-synth` does not ship, so both targets failed at link time. `make full2` builds the chugin from source

- Set `CHUCK_PARAM_IS_REALTIME_AUDIO_HINT` to 1 at startup; it had been left at its default of 0 even though `chuck~` is always driven from the MSP audio callback

- Registered per-instance `chout`/`cherr` callbacks in addition to the process-wide `stdout`/`stderr` ones, so ChucK's `<<< >>>` output and the VM's own printing are both captured

- `abort` and `removeall` now report unconditionally via `object_post`, rather than through the gated helpers, which at the time could not reach the user at all

- `removeall` now reports the shred count and notes that global UGens survive shred removal

- Logging helpers take `const char* fmt`, removing the need for a `(char*)` cast at every call site

- Separated this object's reporting verbosity from the ChucK VM's log level, via a new `@verbose` attribute (`0` quiet, `1` normal, `2` debug; also settable as a message). `loglevel` now means only what `ChucK::setLogLevel()` means
  - Previously `x->loglevel` did both jobs, and `ck_new` set it to `CK_LOG_SYSTEM` (2) against helper thresholds of 4, 5 and 6, so 47 of the 118 reporting calls could never appear. Raising the level to reach them also made the engine verbose

  - `@verbose` defaults to 0, which is what the old gating amounted to in practice, so this changes no observable behaviour; it makes the output reachable without side effects on the engine

  - `ck_warn` is no longer gated at all: a warning nobody sees is not a warning

  - Query answers in `status`, `vm`, `chugins` and `loglevel` now report unconditionally, since a question that returns nothing is indistinguishable from a broken object

  - See `source/docs/logging.md`

- Made `loglevel` honestly process-global. It maps to `ChucK::setLogLevel()`, which is static, so one level is shared by every `chuck~` in the process; the code had kept a stale per-instance copy alongside it. Setting the level on one object left the others' copies stale, and querying it with no argument mutated the queried object's copy as a side effect. The copy is removed: `ck_loglevel` reads and writes the shared VM state directly, and the package default is now applied once by the first instance rather than re-asserted (and thus clobbered) by every new object. Per-object reporting is what the new `@verbose` is for

- Replaced the eleven GitHub workflows with two. `build.yml` is manual and builds any variant on any current runner, all variants at once if asked. `release.yml` runs when a version tag is pushed. It builds the arm64, Intel and Windows packages in parallel, assembles the multi package from the first and last, creates the GitHub release with notes from the tag's CHANGELOG section, and attaches the four packages as zips. Signed dmgs are still produced locally. The old set targeted the retired `macos-12` and `macos-13` runners, ran two different workflows on every release, and did not install every dependency the `brew` target needs

### Fixed

- Fixed sample rate changes being ignored. `ck_dsp64()` received the host rate and discarded it, leaving the VM at the rate captured when the object was created, so changing Max's sample rate afterwards caused pitch and timing to drift. The rate is now forwarded to the VM via `setParam()`

- Fixed `set float[i]` and `set float[k]` silently discarding the fractional part of every value. `atom_getfloat()` was assigned to a `long`, truncating before the value reached the VM, so `set float[i] a 0 0.5` stored `0.0`

- Fixed 13 format string mismatches, mostly `%d` applied to 64-bit types, which printed incorrect values and were formally undefined behaviour

- Fixed `ChucK::globalCleanup()` being called whenever any `chuck~` was freed, rather than once when the last one goes away as its contract requires. It shuts down the HID manager, serial IO and the keyboard-hit manager process-wide, so closing one `chuck~` pulled those subsystems out from under every other instance still running. Audio, the VM and the type system are untouched by it, so instances not using HID, serial or keyboard input were unaffected, which is why this went unnoticed

- Fixed `get` replies and event notifications not being attributable to a specific `chuck~` object. The callback-id overloads are now used, with the id encoding both the instance and the request, so replies reach the object that asked

- Fixed `@tap` being documented in the README where the implemented attribute is `@ntap`. The documented form was silently ignored by Max, producing no tap outlets

- Fixed a `size_t` to `int` truncation in `replace_character()`

- Fixed the Windows build of `maxin.cpp` and `maxclock.cpp`, where `std::min` and `std::max` collided with the `min` and `max` macros from `windows.h`

- Fixed `HostClock.bar()`, `beatInBar()` and `unit()` answering for the previous beat when asked exactly on a boundary. At 44.1 kHz, `toNextBeat() => now` lands a few 1e-14 ticks short of the beat and `floor` rounded down. A position within half a sample of a boundary now counts as on it, the rule `toNext()` and the jump detector already use. Found by the same test in pd-chuck's port of `HostClock`

## [0.2.2]

### Changed

- Made `run_needs_audio` default to 1 as an additional safeguard for issue #11

### New Features

#### New ChucK API Messages

- Added `@ntap` attribute and `tap` message for reading audio samples from global UGens
  - Enables tapping into global UGens declared in ChucK code for signal routing to Max

  - Supports up to 16 independent tap outlets, each can tap a different global UGen

  - Usage: `[chuck~ 2 @ntap 2]` creates 2 audio channels + 2 tap outlets

  - Tap message syntax:
    - `tap` - clear all tap outlets

    - `tap <ugen>` - set all outlets to tap the same UGen

    - `tap <outlet> <ugen>` - set specific outlet to tap a UGen (e.g., `tap 1 osc1`)

    - `tap <outlet>` - clear specific outlet

  - Requires `1 => ugen.buffered` in ChucK code to enable sample capture

- Added `param` message for querying and setting ChucK VM parameters
  - `param` (no args): lists all available parameters with their current values

  - `param <name>`: get specific parameter value

  - `param <name> <value>`: set parameter value

  - Supports integer, string, and string list parameter types

- Added `shreds` message for shred introspection
  - `shreds`: list all shreds with IDs, names, and state

  - `shreds ready`: list ready (running) shreds

  - `shreds blocked`: list blocked (waiting) shreds

  - `shreds <id>`: detailed info about specific shred

  - `shreds highest/last/next/count`: query shred ID info

- Added `removeall` message as a direct way to remove all shreds
  - Equivalent to `remove all` but more discoverable

  - Unlike `clear vm`, preserves VM state (globals, etc.)

- Added `adaptive` message for runtime control of adaptive block processing
  - `adaptive`: query current adaptive mode status

  - `adaptive <size>`: set adaptive mode (0 to disable, >1 to enable with max block size)

  - Can improve CPU performance for certain workloads

#### ChucK and Chugins Updates

- Updated `chuck` source and examples to latest `1.5.5.8-dev (chai)`
  - Refreshed `source/projects/chuck/core` from upstream (compile, emit, globals, instr, lang, type, ugen_xxx, ulib_math, util_math, util_network, util_platforms, util_thread)

  - Refreshed `examples/` from upstream, including new `examples/math/spherical-harmonics.ck` and `examples/spatial/ambisonic-encoding.ck`

  - Relocated `tap_test.ck` / `tap_test2.ck` into `source/projects/examples/test/` so they survive future `update.sh` runs

  - Patched `source/scripts/update.sh` to recreate the `examples/chuck` symlink (wiped by the examples-dir replacement)

- Added `VST3` chugin

- Added `CLAP` chugin (macOS and Windows)

- Added `AudioUnit` chugin (macOS only)

- Added `AbletonLink` chugin for tempo synchronization with Link-enabled applications
  - Real-time tempo and beat grid synchronization across network

  - Compatible with Ableton Live, Max/MSP, and other Link-enabled software

  - Configurable quantum, resolution, and latency offset settings

  - Thread-safe implementation optimized for audio processing

#### Other

- Added improved auto-update script to make it easier to update examples

### Security and Stability Fixes

- Security
  - Fixed potential command injection vulnerability in `ck_edit` function by adding input validation for editor and file paths

  - Added path validation function `is_safe_path()` to prevent directory traversal attacks in file operations

  - Enhanced `ck_check_file()` with security validation to block unsafe path patterns (../, absolute paths, UNC paths)

- Fixed:
  - Crash when running ChucK files with custom events after VM clear ([issue #11](https://github.com/shakfu/chuck-max/issues/11), [chuck #537](https://github.com/ccrma/chuck/issues/537))
    - Root cause: NULL pointer dereference in ChucK core when `get_global_event()` accessed a non-existent global via `std::map::operator[]`

    - Added null checks in `chuck_globals.cpp` for `get_global_event()`, `get_global_ugen()`, and `get_global_object()`

    - Added null guard in `chuck_instr.cpp` (`Chuck_Instr_Alloc_Word_Global::execute()`) to convert crashes into recoverable errors

  - Memory management in `ck_free()` function now includes null checks before deletion to prevent crashes

  - Control flow errors in `ck_check_file()` by adding missing braces around multi-line if statements

  - Enhanced error handling in `ck_edit()` with proper exception handling and validation

  - AudioUnit chugin audio effects now properly process input audio instead of passing through unmodified
    - Added input sample storage and render callback for all AudioUnit types

    - Effects now receive actual audio input while instruments continue to receive silent input

    - Fixes issue where AudioUnit effects like AUDelay were not processing audio in Max/MSP context

  - CLAP chugin now compiles on Windows
    - Added cross-platform dynamic library loading (LoadLibrary/GetProcAddress on Windows, dlopen/dlsym on POSIX)

    - Added cross-platform directory enumeration (FindFirstFile/FindNextFile on Windows, opendir/readdir on POSIX)

    - Fixed CMakeLists.txt to only apply macOS-specific linker flags on Apple platforms

## [0.2.1]

- Fixed a bug in `ck_edit` function in `chuck_tilde.cpp` which caused the editor to fail to open a chuck file if the package was installed in Max packages directory (because that path has a space). Properly quoting the file path did the trick!

- Changed C++ standard used in this project from 14 to 17 to make available `std::filesystem::path`.

## [0.2.0] (Release)

- Added cross-platform package with prefix `-multi` which includes macos arm64 and windows amd64 support.

- Added additional support to building via the alternative `go-task` method.

- Added support for bundling chugins in the external's bundle via `BUNDLED=1` option

- Added support for building (for both MacOS and Windows) `ChuGL.chug`.

- Added new `icon.png`

- Added support for `Regex.chug` chugin for windows build.

- Added Chump as a cmake-compilable subproject.

- Added Windows support to build `chuck~` and standard chugins (except `Regex`).

- Updated ChucK and ChucK examples to `ChucK 1.5.5.3-dev (chai)`

## [0.1.3]

- Added `XML.chug`, last remaining CCRMA chugin.

- Added `Ladspa.chug`.

- `FluidSynth` now works! Can be built if dependencies are available (see README), also added a script to download a couple of standard soundfonts using `make install_sf2`

- Updated chuck to `chuck 1.5.5.1-dev (chai)`

- Updated chuck code base and examples to `chuck 1.5.4.5-dev (chai)`

- Defaults to Max 9 builds

- Updated chuck code base to `chuck 1.5.4.5-dev`

- Added `ConvRev.chug`, `FluidSynth.chug` and `Line.chug`

- Updated chuck code base and examples to `1.5.4.2-dev (chai)`

- Added MAX_VERSION env variable for MAX 9 compatibility

- Tested sucessfully on Max 9

- Updated chuck code base to `1.5.3.2-dev (chai)`

- Updated chuck code base to `1.5.2.6-dev (chai)`

- Added [pdf cheatsheet of chuck~ methods](https://github.com/shakfu/chuck-max/blob/main/media/chuck-max-cheatsheat.pdf)

- Changed `add` syntax: `add <filename:arg1:arg2:..:argN` is no longer allowed due to the ambiguity entailed by Max automatically adding volname prefixes such `Macintosh HD:`. Args must **only** be provided as Max-friendly space separated format: `add <filename> arg1 arg2 .. argN`

- Added `nomp3` build variant for a `full - mp3` build (works better on older macOS systems)

- Added Makefile-based packaging, codesigning and notarization.

## [0.1.2]

- Added a github workflow to automate building the external (no codesigning/notarizing yet)

- Added improved and simplified build guid in README

- Added improved build system using mostly homebrew via `make brew`

- Added test for .mp3 use by `WarpBuf`

- Added mp3 support to libsndfile-using chugins {`Fauck`, `WarpBuf`}

- Added alternative max-friendly style for `add` such that `<filename> arg1 arg2 .. argN` is interpretered as `<filename>:arg1:arg2:argN`

- Added tested for chuck `add` colon-separated args

- Added `ck_info`, `ck_warn`, `ck_debug` for more control and consistency wrt console logging.

- Removed `info` message and merged its functionality with `status` message.

- Reorganized `patchers/contrib` folder given prior bug fix.

- Fix for file searching bug bug which now makes it possible in the case of `[chuck~ 2 abc.ck]` for `abc.ck` to be in found in the same folder as the Max patch which references it.

- Thanks to Professor @gewang for [PR-16](https://github.com/shakfu/chuck-max/pull/16) which fixed the Faust 'crash-on-clone' issue!

- Added `eval` method for adding code from max messages and the textedit widget (see `test_eval.maxpat`).

## [0.1.1]

see [prerelease 0.1.1](https://github.com/shakfu/chuck-max/releases/tag/0.1.1)

- Added `run_needs_audio` attribute to ensure that adding or running shred can only happen when dsp is on.

- Added patcher directory to search paths for `add`ed chuck file.

- Added improved callback demos for global vars

- Changed `remove` message to able to take more than than one shred_id

- Added test for use of global variables and a practical test of its use in a musical patch.

- Fixed bug which prevented sending lists of atoms as chuck arrays.

- Improved path handling: run, add, replace, edit now all use same mechanism to check file validity, fix partial path if file is in `examples`, or otherwise search in Max search path.

- Changed / improved `chuck~.maxhelp` to make it clearer and more readable.

- Added `docs` message to open chuck documentation in browser

- Updated chuck code base to `1.5.2.5-dev (chai)`

- Added fallback search for file based on `locatefile_extended` if given path is not absolute or found in the `chuck-max/examples` folder.

- Added support for setting file and editor attributes, to facilitate use of external editor via setting inspector vars or via setting `editor <path>` and `edit <filename>`. Also double-clicking on the `chuck~` object will open the current file in the specified external editor.

- The`add` and `replace` messages now both handle chuck style file args: `add <path>:<arg1>:<arg2>:<argN>` While this is consistent without chuck treats file arguments, there is some thought to making this more readable and Max friendly in the future by dropping the colons to adopt the following style: `add <path> <arg1> <arg2> ... <argN>`

- Fixed `chuck~` object args to allow just the number of channels as args.

- Added midi player to .maxhelp to demonstrate midi file playback of `chuck~` from Max.

- Added `loglevel` / `loglevel <int>` message for setting chuck log level 0-10. Dropped redundant previous `debug` switch/attribute.

- Added a number of missing chuck messages: `add <filepath>`, `replace <shredID> <filepath>`, `reset id`, `clear vm`, `clear globals`, `time`, `status` along with their respective symbols: `+`, `-`, `--`, `=`, `^`, etc.

- Changed back to keeping all chugins in `chuck-max/examples/chugins` (alternative is to move chugins and faust stdlib to `support`)

- Added support for building the `Faust` or `Fauck` chugin with the `faust` stdlib in `chuck-max/examples/faust`

- Added support for building the `WarpBuf` chugin

- Changed the content and structure of the `examples` folder to more closely resemble the updated chuck examples folder. See the `README.md` file in the folder for a more granular list of changes.

- For macOS, chugins are now installed in the external's `Resources/chugins` folder. The `chugins` folder in `examples` is still searched for chugins in any case

- Removed posix header includes and replaced with x-platform code in aid of eventual windows support

- Added callback mechanism and example

- Added examples for local and global event triggering

- Fixed the `sndbuf.ck` exmample (and added `sndbuf1.ck`) to demonstrate wav file playback via `SndBuf` with some samples

- Changed `signal` message name to `sig` as it conflicted with a global Max message `signal`

- Added optional channels argument which to set more channels at object creation

- Changed `info`: now shows `<object id> - <shred-id>`

- Added test for two object instances running simultaneously

- Added `info` message to list running shreds in the console

- Update to chuck 1.5.2.3-dev (chai)

## [0.1.0]

- Initial support for chuck 1.5.1.3

- Support for Linux

- Support for macOS
