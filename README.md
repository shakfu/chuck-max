# chuck-max - the ChucK engine embedded in a Max/MSP external

![chuck~ help](https://github.com/shakfu/chuck-max/blob/main/media/screenshot-min.png)

This cross-platform project combines the power of [ChucK](https://chuck.stanford.edu) audio programming with the flexibility of [Max/MSP](https://cycling74.com). It includes a custom Max/MSP object, `chuck~`, that runs version `1.5.5.9-dev (chai)` of the ChucK engine for real-time sound synthesis and audio processing, and two UI objects: `ck_code`, a ChucK editor, and `ck_shreds`, a shred monitor.

## Quick Start

**For the impatient**: Download the pre-compiled `chuck-max` packages from [Releases](https://github.com/shakfu/chuck-max/releases) and check out the [cheatsheet](https://github.com/shakfu/chuck-max/blob/main/media/chuck-max-cheatsheat.pdf).

## Overview

`chuck-max` is a cross-platform open-source Max package that embeds the [ChucK](https://chuck.stanford.edu) audio programming language engine in a Max/MSP external (`chuck~`). This powerful integration allows you to:

- **Generate and process audio** by running ChucK files and evaluating code with real-time control of parameters.

- **Layer multiple sounds** from a single instance by running multiple ChucK files concurrently  

- **Modify audio processes on-the-fly** using ChucK messages via Max messages.

- **Interact with Max** via MIDI and OSC protocols

- **Talk to the patch from ChucK** through bound host classes: `Host.msg` and `Host.send*` out, `HostIn` in, `HostBuffer` and `HostBufPlay` for `buffer~`, `HostClock` for the transport

- **Live-code in the patch** with `ck_code`, a ChucK editor box with syntax highlighting, and watch the VM with `ck_shreds`, a table of running shreds (see [Editor and Shred Monitor](#editor-and-shred-monitor))

### Key Features

- **Complete ChucK Examples**: Includes a full set of current ChucK examples

- **Rich ChucK plugin (Chugin) Ecosystem**: Includes default [CCRMA chugins](https://github.com/ccrma/chugins) as well as (for macOS):
  - `WarpBuf` - Time-stretching and pitch-shifting.

  - `Faust` - LLVM-based DSP platform.

  - `FluidSynth` - Software synthesizer with SoundFont support.

- **Extra chugins**: include experimental plugins:
  - `AbletonLink` - syncronization using ableton link

  - `AudioUnit` - audio unit plugin support (macOS only)

  - `CLAP` - clap plugin support

  - `VST3` - vst3 plugin support

- **Max Integration**: Comprehensive Max patchers for testing and demonstration

- **Community Contributions**: User-contributed patchers and code examples

## Build Guide

The base `chuck-max` system consists of a Max package with the `chuck~` external, the default set of [CCRMA chugins](https://github.com/ccrma/chugins) and extensive examples, tests and Max patchers.

To get up and running, type the following while in the Max `Packages` directory.

```sh
git clone --recursive https://github.com/shakfu/chuck-max.git
cd chuck-max
```

### Building on Windows

Building the base system on Windows requires [Visual Studio Community Edition](https://visualstudio.microsoft.com/vs/community/) or higher and [cmake](https://cmake.org) to be available on your system.

If `make.exe` is available in your PATH via something like [w64devkit](https://github.com/skeeto/w64devkit), then `make` will build the base system on Windows. Otherwise, type the following:

```sh
mkdir build
cd build
cmake ..
cmake --build . --config Release
cmake --install . --config Release
```

Note that the advanced chugins --`Faust.chug`, `WarpBuf.chug` and `FluidSynth.chug` -- are not yet implemented on Windows.

### Building on MacOS

Building `chuck-max` on MacOS requires the following:

1. Xcode from the App store or Xcode Command Line Tools via `xcode-select –install`

2. The [Homebrew](https://brew.sh) package system[^1].

#### Base MacOS Build

To build the base system, install the following dependencies using [Homebrew](https://brew.sh) as follows:

```sh
brew install cmake bison flex
```

If you've cloned the `chuck-max` package outside of `$HOME/Documents/Max [8 | 9]/Packages`, then `make setup` will create a symlink of the folder in the `Packages` directory and make it available to Max.

Now it should be possible to build the base system with either of the following two options:

- `make` or `make native`: builds the external using your machine's native architecture which is `arm64` for Apple Silicon Macs and `x86_64` for Intel Macs. This is the default build option.

- `make universal`: build the external as a `universal` binary making it compatible with both Mac architectural variants. This is useful if you want share the external with others in a custom Max package or standalone.

#### Full MacOS Build

A few advanced chugins, `Faust.chug`, `WarpBuf.chug` and `FluidSynth.chug` are not included in the Base system by default, these are:

1. The [Faust](https://github.com/ccrma/fauck) chugin incorporates the full llvm-based [faust](https://faust.grame.fr) engine and DSP platform, making it exceptionally powerful and larger in size compared to other chugins, approximately 45 MB when stripped down. It necessitates at least two output channels to function correctly and utilizes the [libsndfile](https://github.com/libsndfile/libsndfile) library.

2. The [WarpBuf](https://github.com/ccrma/chugins/tree/main/WarpBuf) chugin enables time-stretching and independent transposition of an audio file's pitch. This functionality is achieved through the use of the [rubberband](https://github.com/breakfastquay/rubberband), [libsndfile](https://github.com/libsndfile/libsndfile), and [libsamplerate](https://github.com/libsndfile/libsamplerate) libraries.

3. The [FluidSynth](https://github.com/FluidSynth/fluidsynth?tab=readme-ov-file) chugin is a software synthesizer based on the SoundFont 2 specifications. On MacOS, it requires [libsndfile](https://github.com/libsndfile/libsndfile) as well.

For a full MacOS build which includes the above chugins, use `Homebrew` again to install the following dependencies:

```sh
brew install autogen automake rubberband libsamplerate
```

This is actually an abbreviated way to install all the dependencies and sub-dependencies:

![macos-adv-deps](https://github.com/shakfu/chuck-max/blob/main/media/macos-adv-deps.svg)

After these are installed, type the following for a full `chuck-max` build[^2]:

```sh
make brew
```

`make brew` builds `Faust.chug` and `WarpBuf.chug`. It does not build `FluidSynth.chug`, because Homebrew's `fluid-synth` ships no static library. To build that chugin from source, `brew install portaudio glib gettext` and run `make full2`, which builds every dependency under `build/thirdparty`.

[^1]: It is also possible to build `chuck-max` and some of the advanced chugins on MacOS using alternative methods. These are outlined in the [alternative-build-guide](https://github.com/shakfu/chuck-max/blob/main/source/docs/alternative-build-guide.md)).

[^2]: There is experimental support for building [chump](https://github.com/ccrma/chump) via `make chump`. See the [chump-build-guide](https://github.com/shakfu/chuck-max/blob/main/source/docs/chump-build-guide.md) for further details about install requirements.

## User Guide

- The `chuck~` object can take the following arguments:

  - `[chuck~]` : single channel in/out, no default chuck file

  - `[chuck~ <N>]` : N channel in/out, no default chuck file

  - `[chuck~ <filename>]` : single channel in/out with default chuck file

  - `[chuck~ <N> <filename>]` : N channels with default chuck file

  - `[chuck~ <N> @ntap <M>]` : N audio channels + M tap outlets for reading global UGens

It's recommended to choose 2 channels for stereo audio.

Outlets are laid out left to right as: `N` audio outlets, then `M` tap outlets if `@ntap` is set, then a single reply outlet. The reply outlet is not a signal outlet; it reports values and notifications to the patch and is described under [The Reply Outlet](#the-reply-outlet). ChucK code can also address the patch directly through the [Host Classes](#host-classes).

If a `<filename>` argument is given it will be searched for according to the following rules:

1. Assume it's an absolute path, use it if it exists.

2. Assume that it's a partial path with the package's `examples` folder as a prefix. So if `stk/flute.ck` is given as `<filename>`, the absolute path of the package `examples` folder is prepended to it and if the resulting path exists, it is used.

3. Assume `<filename>` exists in the parent patcher's directory. Test that this is the case and if it is, use it. This is useful if you want to package patchers and chuck files together.

4. Use Max's `locatefile_extended` search function to search for the `<filename>` in the Max search path. The first successul result will be used.

### Core Messages

As of the current version, `chuck~` implements the core Chuck vm messages as Max messages:

| Action                            | Max msg                      | Max msg (alias)              |
| :-------------------------------- | :--------------------------- | :--------------------------  |
| Add shred from file               | `add <file> [arg1 arg2 .. ]` | `+ <filepath> [args]`        |
| Run chuck file (save last used)   | `run <file>`                 |                              |
| Eval code as shred                | `eval <code>`                |                              |
| Add code as a named shred         | `addcode <name> <code>`      |                              |
| Replace shred with named code     | `replacecode <shredID> <name> <code>` |                     |
| Remove shred                      | `remove <shredID>`           | `- <shredID>`                |
| Remove last shred                 | `remove last`                |                              |
| Remove all shreds                 | `remove all`                 | `removeall`                  |
| Replace shred                     | `replace <shredID> <file>`   | `= <shredID> <file>`         |
| List running shreds               | `status`                     |                              |
| Clear vm                          | `clear vm`                   | `reset`                      |
| Clear globals                     | `clear globals`              |                              |
| Reset id                          | `reset id`                   |                              |
| Abort the running shred           | `abort`                      |                              |
| Time                              | `time`                       |                              |

*Note on `removeall` vs `reset`*: `removeall` removes shreds but preserves VM state, and global UGens are VM state rather than shred state. A patch whose sound comes from a `global SinOsc g => dac` will keep sounding after every shred is gone. Use `reset` (`clear vm`) to clear globals and the type system as well.

*Note on `abort`*: `abort` flags the shred currently executing inside the VM, which `remove` cannot do for a shred stuck in a loop that never advances time. It only has a target while the VM is mid-computation, so on a healthy patch it will correctly report that there is nothing to abort.

It's worth reading the [ChucK Language Specification's section on Concurrency and Shreds](https://chuck.cs.princeton.edu/doc/language/spork.html) to get a sense of what the above means. The first paragraph will be quoted here since it's quite informative:

> ChucK is able to run many processes concurrently (the process behave as if they are running in parallel). A ChucKian process is called a shred. To spork a shred means creating and adding a new process to the virtual machine. Shreds may be sporked from a variety of places, and may themselves spork new shreds.

### Utility Messages

The core set of chuck vm messesages is also extended in `chuck-max` with the following utility messages:

| Action                                  | Max msg                      |
| :-------------------------------------- | :--------------------------- |
| Set file attribute (does not run)       | `file <path>`                |
| Set full path to editor attribute       | `editor <path>`              |
| Prevent running shreds when dsp is off  | `run_needs_audio`            |
| Open file in external editor            | `edit <path>`                |
| Probe chugins                           | `chugins`                    |
| Get/set ChucK VM loglevel (0-10)        | `loglevel` & `loglevel <n>`  |
| Get/set object verbosity (0-2)          | `verbose` & `verbose <n>`    |
| Deliver a message to `HostIn` shreds    | `msg <name> <args...>`       |
| Get state of chuck vm                   | `vm`                         |
| Launch chuck docs in a browser          | `docs`                       |
| Clear Max console                       | `clear console`              |
| Set global UGen to tap                  | `tap <ugen_name>`            |
| Tap a multichannel UGen across outlets  | `tap <outlet> <ugen> <n>`    |
| Clear tap (output silence)              | `tap`                        |
| List all VM parameters                  | `param`                      |
| Get VM parameter value                  | `param <name>`               |
| Set VM parameter value                  | `param <name> <value>`       |
| List all shreds                         | `shreds`                     |
| List ready/blocked shreds               | `shreds ready/blocked`       |
| Get shred info                          | `shreds <id>`                |
| Query shred IDs                         | `shreds highest/last/next`   |
| Get adaptive mode status                | `adaptive`                   |
| Set adaptive block size                 | `adaptive <size>`            |

### Parameter Messages

Once a shred is running you can change its parameters by sending values from Max to the `chuck~` object. To this end, ChucK makes available three mechanisms: global variables, global events, and callbacks which are triggered by events. `chuck~` maps these chuck language elements to corresponding Max/MSP constructs as per the following table:

| Action                            | ChucK              | Max msg                      |
| :-------------------------------- | :----------------  | :--------------------------  |
| Change param value (untyped)      | global variable    | `<name>` `<value>`           |
| Dump global variables to console  | global variable    | `globals`                    |
| Trigger named event               | global event       | `sig <name>`                 |
| Trigger named event all shreds    | global event       | `broadcast <name>`           |

You change a global variable by sending a `<variable-name> <value>` message to a `chuck~` instance where the `value` can be an `int`, `float`, `string`, `array of ints` or `floats`, etc. You can also trigger events by sending `sig` or signal messages, `broadcast` messages as per the above table.

*Note*: You can't use the ChucK types of `dur` or `time` in Max. Also, while in the above case, the Max msg seems untyped, it must match the type of the chuck global variable. So if you connect a Max number or flonum object to a message box, it needs to match the type of the global variable (int/float); on a mismatch the value is not set and `chuck~` warns. A list of numbers, `<name> v1 v2 ...`, sets a whole array; to set one element, use `set int[i]` or `set float[i]`.

See `help/chuck~.maxhelp` and patchers in the `patchers/tests` directory for a demonstration of current features.

### Parameter Messages using Callbacks (Advanced Usage)

In addition to the typical way of changing parameters there is also an extensive callback system which includes listening / stop-listening for events associated with callbacks, triggering them via `sig` and `broadcast` messages and also setting typed global variables via messages and symmetrically getting their values via typed callbacks:

| Action                            | ChucK              | Max msg                              |
| :-------------------------------- | :----------------  | :----------------------------------- |
| Listen to event (one shot)        | global event       | `listen <name>` or `listen <name> 0` |
| Listen to event (forever)         | global event       | `listen <name> 1`                    |
| Stop listening to event           | global event       | `unlisten <name>`                    |
| Trigger named callback            | global event       | `sig <name>`                         |
| Trigger named callback all shreds | global event       | `broadcast <name>`                   |
| Get int variable                  | global variable    | `get int <name>`                     |
| Get float variable                | global variable    | `get float <name>`                   |
| Get string variable               | global variable    | `get string <name>`                  |
| Get int array                     | global variable    | `get int[] <name>`                   |
| Get float array                   | global variable    | `get float[] <name>`                 |
| Get int array indexed value       | global variable    | `get int[i] <name> <index>`          |
| Get float array indexed value     | global variable    | `get float[i] <name> <index>`        |
| Get int associative array value   | global variable    | `get int[k] <name> <key>`            |
| Get float associative array value | global variable    | `get float[k] <name> <key>`          |
| Set int variable                  | global variable    | `set int <name> <value>`             |
| Set float variable                | global variable    | `set float <name> <value>`           |
| Set string variable               | global variable    | `set string <name> <value>`          |
| Set int array                     | global variable    | `set int[] <name> v1, v2, ..`        |
| Set float array                   | global variable    | `set float[] <name> v1, v2, ..`      |
| Set int array indexed value       | global variable    | `set int[i] <name> <index> <value>`  |
| Set float array indexed value     | global variable    | `set float[i] <name> <index> <value>`|
| Set int associative array value   | global variable    | `set int[k] <name> <key> <value>`    |
| Set float associative array value | global variable    | `set float[k] <name> <key> <value>`  |

### The Reply Outlet

The rightmost outlet reports data to the patch. Previously this information was only printed to the Max console, where it could be read but not acted upon.

| Message                    | Sent when                             |
| :------------------------- | :------------------------------------ |
| `val <name> <value...>`    | a `get` request completes             |
| `event <name>`             | a global event fires, while listening  |
| `shred add <id> <name>`    | a shred is sporked                    |
| `shred remove <id>`        | a shred is removed                    |
| `shred dump <id> <name> <elapsed> ...` | in reply to `shreds dump`  |
| `global <name> <type>`     | one per variable, in reply to `globals` |
| `msg <name> <args...>`     | a shred calls `Host.msg()`            |

The selector is always one of the five words above, and any name coming from your ChucK code appears as an argument rather than as the selector. This means no global variable name can be mistaken for a control message: a ChucK file may declare `global int shred;` without ambiguity. Route the outlet with:

```text
[route val event shred global msg]
```

Replies are generated on the audio thread and delivered on the main thread. If replies are produced faster than the patch consumes them the queue will drop rather than block, which is the appropriate trade-off in a real-time context.

### Host Classes

`chuck~` binds six classes into every VM with `ChucK::bind()`. They need no chugin, live in the global namespace, and survive `reset`. The names are host-neutral and shared with [pd-chuck](https://github.com/shakfu/pd-chuck) and numchuck, so one `.ck` file runs in each host that binds them.

| Class                   | Direction                           | Delivery                                   |
| :---------------------- | :---------------------------------- | :----------------------------------------- |
| `Host.msg()`            | ChucK to the reply outlet           | queued, next main-thread tick              |
| `Host.send*()`          | ChucK to `[receive <name>]`         | queued, next main-thread tick              |
| `HostIn` / `HostMsg`    | Max `msg <name> ...` to a shred     | queued, next audio block                   |
| `HostBuffer`            | ChucK reads and writes a `buffer~`  | immediate, audio thread                    |
| `HostBufPlay`           | UGen that plays a `buffer~`         | per sample                                 |
| `HostClock`             | Max transport in ChucK time         | snapshot per block, extrapolated per sample |

Each class has an example in `examples/max/max_*.ck` and a patcher in `patchers/tests/test_max_*.maxpat`. Design notes and limits are in `source/docs/dev/bind.md`.

#### `Host.msg`: ChucK to the reply outlet

Pushing a value to the patch used to take a `global` variable, a `global Event`, a `listen` and a `get` round trip. `Host.msg(name, ...)` does it in one call. It arrives at the reply outlet as `msg <name> <args...>`:

```chuck
SinOsc s => dac;
while (true) {
    Math.random2f(200, 800) => float f => s.freq;
    Host.msg("freq", f);           // reply outlet: msg freq 437.2
    250::ms => now;
}
```

Route it with `[route msg]` then `[route freq]`. The call is overloaded on the second argument:

| Call                              | Output               |
| :-------------------------------- | :------------------- |
| `Host.msg("done")`                | `msg done`           |
| `Host.msg("freq", 440.0)`         | `msg freq 440.`      |
| `Host.msg("file", "kick.wav")`    | `msg file kick.wav`  |
| `Host.msg("pair", [440.0, 0.5])`  | `msg pair 440. 0.5`  |

An `int` promotes to the float overload. A list holds at most 63 values. Messages are timed in ChucK logical time but delivered on the main thread, so they carry main-thread jitter: use them for control data, not as a clock.

#### `Host.send*`: ChucK to `[receive]`

`Host.sendBang`, `sendFloat`, `sendSymbol` and `sendList` deliver to every `[receive <name>]` in the Max process, as `[send]` does. No patch cord to `chuck~` and no `[route msg]` is needed:

```chuck
Host.sendBang("go");                  // every [r go] gets bang
Host.sendFloat("freq", 440.0);        // float 440.
Host.sendSymbol("file", "kick.wav");  // symbol kick.wav
Host.sendList("xy", [0.2, 0.7]);      // list 0.2 0.7
```

Differences from `Host.msg`:

- Receive names are shared by the whole Max process. Two `chuck~` objects, or two copies of an abstraction, that call `sendFloat("freq", ...)` reach the same `[r freq]`. `Host.msg` reaches only the sending object's outlet.

- Lists hold floats only, at most 32 elements. Send a string with `sendSymbol`.

- `sendSymbol` sends `symbol <value>`, so `[r]` outputs the `symbol` selector, as Pd does.

- The queue holds 256 calls between drains. Further calls are dropped, and the drain posts a warning with the count.

#### `HostIn` / `HostMsg`: Max to a shred

The `msg <name> <args...>` message to `chuck~` delivers a mixed-type list to every `HostIn` that has registered the name. `HostIn` extends `Event` and follows `OscIn` / `OscMsg`:

```chuck
SinOsc s => ADSR env => dac;
HostIn min;
min.addAddress("note");
HostMsg m;
while (true) {
    min => now;
    while (min.recv(m)) {
        Std.mtof(m.getInt(0)) => s.freq;
        m.getFloat(1) * 0.5 => s.gain;
        if (m.getString(2) != "legato") env.keyOn();
    }
}
```

Max: `[msg note 60 0.8 legato(` into `chuck~`. Compared with setting a `global`, one message carries the values and wakes the shred, the arguments can mix types, and nothing has to be declared `global`.

| Member                                | Returns                                                       |
| :------------------------------------ | :------------------------------------------------------------ |
| `HostIn.addAddress(string)`           | registers a name; callable more than once                     |
| `HostIn.recv(HostMsg)`                | moves the oldest message into the `HostMsg`; 0 if none        |
| `HostMsg.name()`                      | the name: `note` in `msg note 60`                             |
| `HostMsg.numArgs()`                   | arguments after the name                                      |
| `HostMsg.getInt(i)`, `getFloat(i)`    | argument `i`; int and float convert either way, strings give 0 |
| `HostMsg.getString(i)`                | argument `i`; numbers give `""`                               |

Messages are delivered at the start of the next audio block. Limits: 32 arguments per message, 128 messages queued between blocks, 64 unread messages per `HostIn`. `msg` is an inlet selector, so a ChucK global named `msg` must be set with `set`.

#### `HostBuffer` and `HostBufPlay`: ChucK and `buffer~`

`HostBuffer` reads and writes the samples of a named `buffer~`:

```chuck
HostBuffer b;
b.name("ckbuf");
while (!b.ready()) 1::ms => now;   // the reference is made on the main thread
b.peek(0, 1) => float x;           // frame 0, channel 1
b.poke(100, 0.5);                  // frame 100, channel 0
```

| Member                                              | Returns                                          |
| :-------------------------------------------------- | :----------------------------------------------- |
| `name(string)`, `name()`                            | set or get the `buffer~` name                    |
| `ready()`                                           | 1 once the `buffer~` exists                      |
| `frames()`, `channels()`, `sampleRate()`            | 0 if not ready                                   |
| `peek(frame)`, `peek(frame, chan)`                  | the sample; 0 if out of range or not ready       |
| `poke(frame, value)`, `poke(frame, chan, value)`    | writes the sample; ignored if out of range       |

Channels count from 0, as ChucK arrays do. Each `peek` and `poke` locks the buffer, so a shred that reads every sample is costly. For playback use `HostBufPlay`, a UGen that plays one channel of a `buffer~`:

```chuck
HostBufPlay p => dac;
p.name("ckbuf");        // restarts from frame 0, as SndBuf.read does
1 => p.loop;
-0.5 => p.rate;         // half speed, backward
```

`pos` (frames), `rate`, `loop` (default 0), `interp` (1 linear, the default; 0 none) and `channel` (from 0) are settable. Without `loop`, playback stops at either end and outputs 0. A `buffer~` at another sample rate plays at its own pitch, as `SndBuf` does for files. While the `buffer~` is missing the output is silent and the position holds. Stereo takes two instances. Both classes follow a `buffer~` that is created, resized or deleted after `name()` was called.

#### `HostClock`: the Max transport

ChucK and Max share one sample clock, so `now` cannot drift from the transport. What ChucK lacked was the transport's state. `HostClock` extends `Event` and exposes it:

```chuck
HostClock clk;
while (true) {
    clk.toNextBeat() => now;
    <<< clk.bar(), clk.beatInBar() >>>;
}
```

| Member                  | Returns                                   |
| :---------------------- | :---------------------------------------- |
| `ticks()`               | transport position at `now`               |
| `tempo()`               | BPM                                       |
| `running()`             | 1 if running                              |
| `beat()`                | `dur` of one beat                         |
| `toNextBeat()`          | `dur` to the next beat boundary           |
| `toNext(float ticks)`   | `dur` to the next multiple of `ticks`     |
| `bar()`, `beatInBar()`  | bar and beat at `now`, from 1             |
| `unit()`                | ticks into the current beat               |

- The transport is read once per block and extrapolated per sample from the shred's own `now`, so `toNextBeat()` resolves within the block rather than at its boundary.

- `toNext` never returns zero. On a boundary it returns a full period, so a wait loop cannot stall. A shred that starts exactly on a beat must play that beat itself; `examples/max/max_clock.ck` checks `unit()`.

- A stopped transport answers `toNext` as if it started now. `ticks()` stays frozen.

- A beat is `resolution * 4 / denom` ticks, so 6/8 counts eighth notes.

- The event broadcasts on start or stop, tempo change, time signature change, and any jump of more than half a sample (seek, loop, audio restart). A wait computed before a tempo change finishes at the old tempo; `max_clock.ck` restarts its loop on each broadcast.

- Only the global transport is read. Named transports are not supported.

ChucK can act as tempo master: `Host.msg("tempo", 128)` through `[route msg]` into `[transport]`.

### Tapping Global UGens

The `@ntap` attribute allows you to read audio samples directly from global UGens declared in your ChucK code. This enables advanced signal routing where ChucK-generated audio can be processed separately in Max.

**Setup:**

Create a `chuck~` object with the `@ntap` attribute specifying the number of tap outlet channels:

```text
[chuck~ 2 @ntap 2]
```

This creates an object with 2 audio input/output channels plus 2 additional tap outlets.

**ChucK Code:**

In your ChucK file, declare a global UGen and route audio to it:

```chuck
// Declare a global UGen for Max to tap
global Gain gTap => blackhole;

// Route your synthesis to it
SinOsc osc => gTap;
osc => dac;  // still hear it through normal output

440 => osc.freq;
while(true) 1::second => now;
```

**Max Usage:**

After running the ChucK file, send the `tap` message to specify which global UGen to read:

| Action                                   | Max msg                            |
| :--------------------------------------- | :--------------------------------- |
| Tap one UGen from every outlet            | `tap <ugen>`                       |
| Tap a UGen from one outlet                | `tap <outlet> <ugen>`              |
| Tap a multichannel UGen across outlets    | `tap <outlet> <ugen> <nchannels>`  |
| Clear one outlet                          | `tap <outlet>`                     |
| Clear all outlets                         | `tap`                              |

Outlet numbers are 1-based. Cleared outlets emit silence.

**Multichannel UGens:**

A UGen with more than one channel, such as `Pan2`, can fill a run of consecutive outlets. `tap 2 stereo 2` assigns both channels of the global `stereo` to tap outlets 2 and 3.

The channel count must match the UGen's own channel count exactly, otherwise the read fails and those outlets emit silence.

```chuck
global Pan2 stereo;
SinOsc src => stereo;
```

ChucK records a global UGen's samples only when the UGen is buffered. `chuck~` sets that flag on a tapped UGen and each of its channels, so ChucK code needs no `buffered` call.

### VM Parameter Querying

The `param` message allows you to query and set ChucK VM parameters at runtime.

**List all parameters:**

```text
param
```

This displays all available parameters grouped by type (integer, string, string list) with their current values.

**Get a specific parameter:**

```text
param SAMPLE_RATE
param WORKING_DIRECTORY
```

**Set a parameter:**

```text
param VM_ADAPTIVE 256
param WORKING_DIRECTORY /path/to/files
```

**Available parameters:**

| Parameter                  | Type        | Description                              |
| :------------------------- | :---------- | :--------------------------------------- |
| SAMPLE_RATE                | int         | Audio sample rate                        |
| INPUT_CHANNELS             | int         | Number of input channels                 |
| OUTPUT_CHANNELS            | int         | Number of output channels                |
| VM_ADAPTIVE                | int         | Adaptive block size (0 = disabled)       |
| VM_HALT                    | int         | Halt VM on no shreds                     |
| CHUGIN_ENABLE              | int         | Enable chugin loading                    |
| DUMP_INSTRUCTIONS          | int         | Dump VM instructions                     |
| DEPRECATE_LEVEL            | int         | Deprecation warning level                |
| VERSION                    | string      | ChucK version (read-only)                |
| WORKING_DIRECTORY          | string      | Default working directory                |
| IMPORT_PATH_SYSTEM         | string list | System chugin search paths               |
| IMPORT_PATH_USER           | string list | User chugin search paths                 |

### Shred Introspection

The `shreds` message provides detailed information about running shreds (ChucK's concurrent processes).

**List all shreds:**

```text
shreds
```

This displays all shreds with their ID, name, and current state (running, ready, or blocked).

**Filter by state:**

```text
shreds ready      <- list shreds ready to run
shreds blocked    <- list shreds waiting on events
```

**Get detailed info about a specific shred:**

```text
shreds 1
```

This shows the shred's name, state flags, wake time, start time, and any arguments.

**Query shred IDs:**

```text
shreds highest    <- highest shred ID ever assigned
shreds last       <- last shred ID assigned
shreds next       <- next shred ID to be assigned
shreds count      <- total number of running shreds
```

**List shreds to the reply outlet:**

```text
shreds dump
```

The other `shreds` forms print to the Max console. `shreds dump` answers out the reply outlet as `shred dump <id> <name> <elapsed> ...`, one triple per shred, with `<elapsed>` in seconds of VM time. The snapshot is taken on the audio thread, so it is safe while shreds are running. `ck_shreds` polls with it.

### Editor and Shred Monitor

Two UI objects work with `chuck~` through its messages and reply outlet. Both need the same wiring: their outlet into `chuck~`, and `chuck~`'s rightmost outlet back into their inlet.

```text
[ck_code]   [ck_shreds]
    |            |
[chuck~ 2]-------+---> reply outlet back into both
```

![ck_code help](https://github.com/shakfu/chuck-max/blob/main/media/ck-code.png)

`ck_code` is an editor box with tree-sitter ChucK highlighting, bracket matching, indentation and word completion. It sends `addcode`, `replacecode` and `remove`:

| Key (Ctrl for Cmd on Windows)  | Action                                          |
| :----------------------------- | :---------------------------------------------- |
| Cmd-Shift-Return               | add the selection, else the buffer, as a new shred |
| Cmd-Return                     | add the selection, else the top-level statements on the caret's line |
| Shift-Return                   | add the selection, else the caret's line        |
| Cmd-\                          | replace this box's latest shred with the buffer |
| Cmd-Backspace                  | remove this box's latest shred                  |

A box owns the shreds named after it: `@shredname`, else the `@file` name, else `untitled-<n>.ck`. Boxes with the same name share shreds. Without the reply cord the box cannot learn its shred ids, so replace adds and remove has nothing to remove. The text is saved in the patcher. `@file` names a `.ck` file, absolute or in the Max search path: when found at load it is read in place of the saved text, and `@autowrite` writes it.

![ck_shreds help](https://github.com/shakfu/chuck-max/blob/main/media/ck-shreds.png)

`ck_shreds` lists every shred in the VM with its id, name and elapsed time, and a button that sends `remove <id>`. It polls with `shreds dump` every `@interval` ms (default 1000) and updates on `shred add` and `shred remove` in between.

See `help/ck_code.maxhelp` and `help/ck_shreds.maxhelp`. Both objects also appear together in `help/chuck~.maxhelp`, `patchers/live_coding.maxpat` and `patchers/tests/test_ck_code.maxpat`.

### Adaptive Block Processing

The `adaptive` message controls ChucK's adaptive block processing mode, which can improve CPU performance for certain workloads.

**Query current status:**

```text
adaptive
```

**Enable adaptive mode:**

```text
adaptive 64       <- enable with max block size of 64 samples
adaptive 128      <- enable with max block size of 128 samples
```

**Disable adaptive mode:**

```text
adaptive 0        <- disable adaptive mode
adaptive 1        <- also disables (size must be > 1 to enable)
```

When adaptive mode is enabled, the shreduler can process multiple samples at once when no shreds need to wake up, reducing per-sample overhead. The max block size limits how many samples can be processed in one batch.

*Note*: The optimal block size depends on your workload. Larger values may improve performance but can affect timing precision for time-sensitive operations. Start with values like 64 or 128 and adjust based on your needs.

### Package Structure

The `chuck-max` package consists of the following folders:

```text
chuck-max
├── examples
│    ├── ai
│    ├── analysis
│    ├── ...
│    ├── **chugins**
│    ├── ...
│    ├── **fauck**
│    ├── **faust**
│    ├── ...
│    ├── **max**
│    ├── ...
│    ├── **test**
│    ├── ...
│    └── warpbuf
├── externals
│    ├── chuck~.mxo
│    ├── ck_code.mxo
│    └── ck_shreds.mxo
├── help
├── media
└── patchers
    ├── abstractions
    ├── contrib
    └── tests
```

Start with the `chuck~.maxhelp` file in the `help` folder for an overview of the external's features. The `media` folder also has a [pdf cheatsheet](https://github.com/shakfu/chuck-max/blob/main/media/chuck-max-cheatsheat.pdf) of available `chuck~` methods.

The `examples` directory contains all chuck examples from the chuck repo, and some additional folders: `chugins` containing chugin binaries, `fauck`, containing `faust.chug` examples, `faust`, containing the faust stdlib, `fluidsynth`, containing fluidsynth examples and soundfonts, `max`, containing chuck files which are used by the max patchers, and `test`, chuck files used by max patcher test files.

In the `patchers` section, there are quite a few patchers demonstrating one feature or other in the `tests` folder, and the `contrib` folder contains excellents advanced examples of uses by `chuck-max` contributors.

## Contributing

We welcome contributions! Please:

1. Fork the repository

2. Create a feature branch

3. Make your changes

4. Submit a pull request

## Related Projects

Used in `chuck-max`:

- [ChuGins](https://github.com/ccrma/chugins): Repository for Officially Supported ChuGins

- [ChuMP](https://chuck.stanford.edu/chump): The ChucK Manager of Packages.

- [Chai](https://chuck.stanford.edu/chai): ChucK for AI.

- [FaucK](https://ccrma.stanford.edu/~rmichon/fauck): Hybridizing the Faust and ChucK Audio Programming Languages.

Our sibling project:

- [pd-chuck](https://github.com/shakfu/pd-chuck): ChucK for Pure Data.

Other ChucK projects:

- [ChuGL](https://github.com/ccrma/chugl): ChucK Graphics Library.

- [WebChuck](https://chuck.cs.princeton.edu/webchuck) for Web-based computer music programming with ChucK.

- [ChucKDesigner](https://github.com/DBraun/ChucKDesigner): ChucK audio integration with TouchDesigner.

- [SMucK](https://chuck.stanford.edu/smuck): Symbolic Music in ChucK.

- [Chunity](https://chuck.stanford.edu/chunity): ChucK for Unity.

- [Chunreal](https://github.com/ccrma/chunreal): ChucK in Unreal Engine.

## Future Integrations

- With [chump](https://chuck.stanford.edu/chump), the chuck package manager: most likely this will take the form of a separate external included in the `chuck-max` package.

- With [chugl](https://github.com/ccrma/chugl), the chuck graphics library if possible. A [chugl branch](https://github.com/shakfu/chuck-max/tree/chugl) which successfully builds chugl on both macos and windows, but chugl is still reliant on being run from the executable so does not yet work on Max (but does not crash it either).

## Credits

This project thanks the following:

- Professors GE Wang and Perry Cook and all chuck and chuggin contributors for creating the amazing ChucK language and chugin ecosystem!

- Professor Perry Cook for co-authoring Chuck and creating the [Synthesis Toolkit](https://github.com/thestk/stk) which is integrated with chuck.

- Professor [Brad Garton](http://sites.music.columbia.edu/brad) for creating the original [chuck~](http://sites.music.columbia.edu/brad/chuck~) external for Max 5. My failure to build it and run it on Max 8 motivated me to start this project.

- David Braun, the author of the very cool and excellent [DawDreamer](https://github.com/DBraun/DawDreamer) project, for creating the excellent [ChucKDesigner](https://github.com/DBraun/ChucKDesigner) project which embeds chuck in a Touch Designer plugin. His project provided a super-clear blueprint on how to embed `libchuck` in another host or plugin system and was essential to this project.
