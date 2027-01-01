{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 2,
            "revision": 2,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [ 224.0, 109.0, 878.0, 744.0 ],
        "showrootpatcherontab": 0,
        "showontab": 0,
        "boxes": [
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 2,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 0.0, 26.0, 878.0, 718.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "id": "t2",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 15.0, 960.0, 33.0 ],
                                    "text": "Load the demo with 'run', then turn on audio at the bottom. Messages below are sent through [s to-chuck]. You should hear a saw oscillator plus a triangle panning across the stereo field. The rightmost outlet is a data outlet reporting values, events and shred changes back to the patch; everything else is audio."
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "ch-1.",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 55.0, 190.0, 20.0 ],
                                    "text": "1. Load and run"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-run",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 77.0, 190.0, 22.0 ],
                                    "text": "run test/help_features.ck"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-run",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 26.0, 99.0, 184.0, 20.0 ],
                                    "text": "loads the demo ChucK file"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-status",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 120.0, 190.0, 22.0 ],
                                    "text": "status"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-status",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 26.0, 142.0, 184.0, 20.0 ],
                                    "text": "lists running shreds"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-time",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 163.0, 190.0, 22.0 ],
                                    "text": "time"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-removeall",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 189.0, 190.0, 22.0 ],
                                    "text": "removeall"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-removeall",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 26.0, 211.0, 184.0, 20.0 ],
                                    "text": "removes shreds, keeps VM state"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-reset",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 232.0, 190.0, 22.0 ],
                                    "text": "reset"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-reset",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 26.0, 254.0, 184.0, 20.0 ],
                                    "text": "clears the VM and globals too"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-abort",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 275.0, 190.0, 22.0 ],
                                    "text": "abort"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-abort",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 26.0, 297.0, 184.0, 20.0 ],
                                    "text": "breaks out of a stuck shred"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "ch-2.",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 225.0, 55.0, 180.0, 20.0 ],
                                    "text": "2. Read globals"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-gi",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 225.0, 77.0, 180.0, 22.0 ],
                                    "text": "get int counter"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-gi",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 231.0, 99.0, 174.0, 20.0 ],
                                    "text": "replies: val counter 17"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-gf",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 225.0, 120.0, 180.0, 22.0 ],
                                    "text": "get float freq"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-gs",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 225.0, 146.0, 180.0, 22.0 ],
                                    "text": "get string label"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-gia",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 225.0, 172.0, 180.0, 22.0 ],
                                    "text": "get int[] steps"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-gfa",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 225.0, 198.0, 180.0, 22.0 ],
                                    "text": "get float[] levels"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-gidx",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 225.0, 224.0, 180.0, 22.0 ],
                                    "text": "get int[] steps 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-gidx",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 231.0, 246.0, 174.0, 20.0 ],
                                    "text": "one element by index"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "ch-3.",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 415.0, 55.0, 185.0, 20.0 ],
                                    "text": "3. Set globals"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-si",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 415.0, 77.0, 185.0, 22.0 ],
                                    "text": "set int counter 100"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-sf",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 415.0, 103.0, 185.0, 22.0 ],
                                    "text": "set float freq 660."
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-sf",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 421.0, 125.0, 179.0, 20.0 ],
                                    "text": "audibly raises the saw pitch"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-ss",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 415.0, 146.0, 185.0, 22.0 ],
                                    "text": "set string label hello"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-sfi",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 415.0, 172.0, 185.0, 22.0 ],
                                    "text": "set float[i] levels 0 0.75"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-sfi",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 421.0, 194.0, 179.0, 20.0 ],
                                    "text": "levels[0] is the saw level"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-any",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 415.0, 215.0, 185.0, 22.0 ],
                                    "text": "freq 550."
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-any",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 421.0, 237.0, 179.0, 20.0 ],
                                    "text": "untyped shorthand, also audible"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "ch-4.",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 610.0, 55.0, 175.0, 20.0 ],
                                    "text": "4. Events"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-listen",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 610.0, 77.0, 175.0, 22.0 ],
                                    "text": "listen tick 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-listen",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 616.0, 99.0, 169.0, 20.0 ],
                                    "text": "replies: event tick"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-unlisten",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 610.0, 120.0, 175.0, 22.0 ],
                                    "text": "unlisten tick"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-sig",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 610.0, 146.0, 175.0, 22.0 ],
                                    "text": "sig tick"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-bcast",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 610.0, 172.0, 175.0, 22.0 ],
                                    "text": "broadcast tick"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-globals",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 610.0, 198.0, 175.0, 22.0 ],
                                    "text": "globals"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-globals",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 616.0, 220.0, 170.0, 20.0 ],
                                    "text": "replies: global <name> <type>"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "ch-5.",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 795.0, 55.0, 185.0, 20.0 ],
                                    "text": "5. Tap global UGens"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-tap1",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 795.0, 77.0, 185.0, 22.0 ],
                                    "text": "tap 1 mono"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-tap1",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 801.0, 99.0, 179.0, 20.0 ],
                                    "text": "the saw, into tap outlet 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-tap2",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 795.0, 120.0, 185.0, 22.0 ],
                                    "text": "tap 2 stereo 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-tap2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 801.0, 142.0, 179.0, 20.0 ],
                                    "text": "panning triangle, outlets 2-3"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-tap0",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 795.0, 163.0, 185.0, 22.0 ],
                                    "text": "tap"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-h-tap0",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 801.0, 185.0, 179.0, 20.0 ],
                                    "text": "clear all taps"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "ch-vm",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 336.0, 400.0, 20.0 ],
                                    "text": "6. VM introspection and settings"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-param",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 358.0, 55.0, 22.0 ],
                                    "text": "param"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-paramrt",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 83.0, 358.0, 202.0, 22.0 ],
                                    "text": "param IS_REALTIME_AUDIO_HINT"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-shreds",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 266.0, 358.0, 55.0, 22.0 ],
                                    "text": "shreds"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-vm",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 329.0, 358.0, 35.0, 22.0 ],
                                    "text": "vm"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-chugins",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 372.0, 358.0, 60.0, 22.0 ],
                                    "text": "chugins"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-loglevel",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 440.0, 358.0, 60.0, 22.0 ],
                                    "text": "loglevel"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-adaptive",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 508.0, 358.0, 60.0, 22.0 ],
                                    "text": "adaptive"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-docs",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 576.0, 358.0, 40.0, 22.0 ],
                                    "text": "docs"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-vm",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 26.0, 382.0, 600.0, 20.0 ],
                                    "text": "These print to the Max window. 'param' and 'shreds' take arguments; see the README."
                                }
                            },
                            {
                                "box": {
                                    "id": "h-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 410.0, 81.0, 22.0 ],
                                    "text": "s #0-to-chuck"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-send",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 118.0, 412.0, 500.0, 20.0 ],
                                    "text": "every message box above feeds this send, to keep the patch readable"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-recv",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 450.0, 79.0, 22.0 ],
                                    "text": "r #0-to-chuck"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-chuck",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 6,
                                    "outlettype": [ "signal", "signal", "signal", "signal", "signal", "" ],
                                    "patching_rect": [ 20.0, 484.0, 317.0, 22.0 ],
                                    "text": "chuck~ 2 @ntap 3",
                                    "varname": "chuck-0"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-ck",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 111.0, 451.0, 760.0, 20.0 ],
                                    "text": "Outlets left to right: 2 audio, then 3 tap outlets (@ntap 3), then the data outlet. The demo uses exactly three: one mono tap and a stereo pair."
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "ch-aud",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 15.5, 599.0, 64.0, 20.0 ],
                                    "text": "Audio out"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-dac",
                                    "maxclass": "ezdac~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 548.0, 45.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "ch-tap",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 90.0, 599.0, 330.0, 20.0 ],
                                    "text": "Tap outlets: mono, then the stereo pair"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-sc1",
                                    "maxclass": "scope~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 90.0, 548.0, 100.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "h-sc2",
                                    "maxclass": "scope~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 198.0, 548.0, 100.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "h-sc3",
                                    "maxclass": "scope~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 306.0, 548.0, 100.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "ch-reply",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 445.0, 526.0, 398.0, 20.0 ],
                                    "text": "Data outlet: values, events and shred changes"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-route",
                                    "maxclass": "newobj",
                                    "numinlets": 5,
                                    "numoutlets": 5,
                                    "outlettype": [ "", "", "", "", "" ],
                                    "patching_rect": [ 430.0, 548.0, 215.0, 22.0 ],
                                    "text": "route val event shred global"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-pv",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 430.0, 584.0, 90.0, 22.0 ],
                                    "text": "print VAL"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-pe",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 526.0, 584.0, 100.0, 22.0 ],
                                    "text": "print EVENT"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-ps",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 632.0, 584.0, 100.0, 22.0 ],
                                    "text": "print SHRED"
                                }
                            },
                            {
                                "box": {
                                    "id": "h-pg",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 738.0, 584.0, 105.0, 22.0 ],
                                    "text": "print GLOBAL"
                                }
                            },
                            {
                                "box": {
                                    "id": "hn-reply",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 430.0, 614.0, 550.0, 33.0 ],
                                    "text": "Selectors always come from chuck~; ChucK variable names travel as arguments, so a global named 'shred' or 'event' can never be mistaken for a control message."
                                }
                            },
                            {
                                "box": {
                                    "id": "f1",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 655.0, 960.0, 20.0 ],
                                    "text": "Sample rate: chuck~ follows the rate set in Max's Audio Status window, updating the VM when it changes."
                                }
                            },
                            {
                                "box": {
                                    "id": "f2",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 675.0, 961.0, 33.0 ],
                                    "text": "removeall vs reset: global UGens belong to the VM rather than to any shred, so a patch whose sound comes from a global keeps sounding after every shred is removed. Use 'reset' to clear globals as well."
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "ch-vm", 0 ],
                                    "hidden": 1,
                                    "order": 1,
                                    "source": [ "h-abort", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "order": 0,
                                    "source": [ "h-abort", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-adaptive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-any", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-bcast", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-dac", 1 ],
                                    "midpoints": [ 89.1, 527.0, 55.5, 527.0 ],
                                    "source": [ "h-chuck", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-dac", 0 ],
                                    "midpoints": [ 29.5, 527.0, 29.5, 527.0 ],
                                    "source": [ "h-chuck", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-route", 0 ],
                                    "midpoints": [ 327.5, 527.0, 439.5, 527.0 ],
                                    "source": [ "h-chuck", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-sc1", 0 ],
                                    "midpoints": [ 148.7, 527.0, 99.5, 527.0 ],
                                    "source": [ "h-chuck", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-sc2", 0 ],
                                    "midpoints": [ 208.3, 527.0, 207.5, 527.0 ],
                                    "source": [ "h-chuck", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-sc3", 0 ],
                                    "midpoints": [ 267.9, 527.0, 315.5, 527.0 ],
                                    "source": [ "h-chuck", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-chugins", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-docs", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-gf", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-gfa", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-gi", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-gia", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-gidx", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-globals", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-gs", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-listen", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-loglevel", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-param", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-paramrt", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-chuck", 0 ],
                                    "source": [ "h-recv", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-removeall", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-reset", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-pe", 0 ],
                                    "source": [ "h-route", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-pg", 0 ],
                                    "source": [ "h-route", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-ps", 0 ],
                                    "source": [ "h-route", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-pv", 0 ],
                                    "source": [ "h-route", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-run", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-sf", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-sfi", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-shreds", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-si", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-sig", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-ss", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-status", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-tap0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-tap1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-tap2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-time", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-unlisten", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "h-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "h-vm", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 116.0, 189.0, 71.0, 22.0 ],
                    "text": "p advanced"
                }
            },
            {
                "box": {
                    "id": "obj-1",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 2,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 224.0, 135.0, 878.0, 718.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-10",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 802.0, 487.0, 45.0, 20.0 ],
                                    "text": "reverb"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-54",
                                    "linecount": 5,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 752.0, 355.0, 95.0, 74.0 ],
                                    "text": "The controls below change params in the default test.ck patch."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-53",
                                    "maxclass": "live.dial",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "float" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 753.0, 540.0, 27.0, 37.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_longname": "live.dial[4]",
                                            "parameter_mmax": 2000.0,
                                            "parameter_modmode": 3,
                                            "parameter_shortname": "live.dial",
                                            "parameter_steps": 1,
                                            "parameter_type": 0,
                                            "parameter_unitstyle": 1
                                        }
                                    },
                                    "showname": 0,
                                    "varname": "live.dial[3]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-51",
                                    "maxclass": "live.dial",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "float" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 753.0, 442.0, 27.0, 37.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_longname": "live.dial[3]",
                                            "parameter_mmax": 0.5,
                                            "parameter_modmode": 3,
                                            "parameter_shortname": "live.dial",
                                            "parameter_steps": 1,
                                            "parameter_type": 0,
                                            "parameter_unitstyle": 1
                                        }
                                    },
                                    "showname": 0,
                                    "varname": "live.dial[1]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-14",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 753.0, 487.0, 44.0, 22.0 ],
                                    "text": "wet $1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-15",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 753.0, 584.0, 102.0, 22.0 ],
                                    "text": "freq_multiplier $1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-114",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 146.0, 658.0, 54.0, 22.0 ],
                                    "text": "s shreds"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-113",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 40.0, 52.0, 22.0 ],
                                    "text": "r shreds"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-110",
                                    "maxclass": "live.dial",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "float" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 732.0, 73.0, 27.0, 37.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_longname": "live.dial[2]",
                                            "parameter_mmax": 5000.0,
                                            "parameter_modmode": 3,
                                            "parameter_shortname": "live.dial",
                                            "parameter_steps": 1,
                                            "parameter_type": 0,
                                            "parameter_unitstyle": 1
                                        }
                                    },
                                    "showname": 0,
                                    "varname": "live.dial[2]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-108",
                                    "linecount": 9,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 753.0, 145.0, 94.0, 127.0 ],
                                    "text": "Move the dial above, turn it above 0 and add the code in the editor to the left. Try different values for the karplus-str.ck patch."
                                }
                            },
                            {
                                "box": {
                                    "fontface": 0,
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-87",
                                    "maxclass": "ck_shreds",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 69.0, 318.0, 248.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-86",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 667.0, 40.0, 48.0, 22.0 ],
                                    "text": "replace"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-84",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 612.0, 40.0, 49.0, 22.0 ],
                                    "text": "remove"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-82",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 573.0, 40.0, 29.5, 22.0 ],
                                    "text": "add"
                                }
                            },
                            {
                                "box": {
                                    "attr": "file",
                                    "id": "obj-80",
                                    "maxclass": "attrui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 343.0, 40.0, 216.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "ck_code_caret": 147,
                                    "ck_code_scroll": 0.0,
                                    "ck_code_text": "global float length;\n\nNoise imp => OneZero lowpass => dac;\nlowpass => Delay delay => lowpass;\n.99999 => float R;\nlength => float L;\nL::samp => delay.delay;\nMath.pow( R, L ) => delay.gain;\n-1 => lowpass.zero;\n1 => imp.gain;\nL::samp => now;\n0 => imp.gain;\n(Math.log(.0001) / Math.log(R))::samp => now;\n\n",
                                    "file": "karplus-str.ck",
                                    "id": "obj-79",
                                    "maxclass": "ck_code",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 343.0, 69.0, 372.0, 248.0 ],
                                    "shredname": ""
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-48",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 633.0, 331.0, 77.0, 22.0 ],
                                    "text": "shreds count"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-70",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 573.0, 331.0, 45.0, 22.0 ],
                                    "text": "shreds"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-73",
                                    "linecount": 4,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 155.0, 456.0, 152.0, 60.0 ],
                                    "text": "First start here: hit the run button and then change the two dials in the bottom right corner of the patch."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-59",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 450.0, 688.0, 207.0, 20.0 ],
                                    "text": "chuck~ can also be used for effects"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "obj-56",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 319.0, 269.0, 318.0, 20.0 ],
                                    "text": "messages",
                                    "textjustification": 1
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-13",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 732.0, 112.0, 58.0, 22.0 ],
                                    "text": "length $1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-22",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 255.0, 331.0, 304.0, 22.0 ],
                                    "text": "eval \"SinOsc s  => dac; .3 => s.gain; 1::hour => now;\""
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-49",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 554.0, 520.0, 29.5, 22.0 ],
                                    "text": "vm"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-47",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 566.0, 456.0, 79.0, 22.0 ],
                                    "text": "clear console"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-50",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 481.0, 485.0, 47.0, 22.0 ],
                                    "text": "globals"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-38",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 611.0, 391.0, 33.0, 22.0 ],
                                    "text": "- 3 4"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-33",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 573.0, 391.0, 29.5, 22.0 ],
                                    "text": "- 6"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-31",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 536.0, 391.0, 29.5, 22.0 ],
                                    "text": "- 5"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 420.0, 363.0, 69.0, 22.0 ],
                                    "text": "remove 1 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-42",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 594.0, 520.0, 34.0, 22.0 ],
                                    "text": "docs"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 0,
                                    "id": "obj-77",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 727.5, 42.0, 118.0, 20.0 ],
                                    "text": "patch parameters",
                                    "textcolor": [ 0.9254901960784314, 0.9254901960784314, 0.9254901960784314, 1.0 ],
                                    "textjustification": 1
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-72",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 105.0, 545.0, 61.0, 22.0 ],
                                    "text": "r to-chuck"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-71",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 352.0, 552.0, 135.0, 22.0 ],
                                    "text": "editor /usr/local/bin/subl"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-69",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 493.0, 552.0, 91.0, 22.0 ],
                                    "text": "edit test/sine.ck"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-66",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 611.0, 363.0, 33.0, 22.0 ],
                                    "text": "- 1 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-65",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 499.0, 391.0, 29.5, 22.0 ],
                                    "text": "- 4"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-64",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 573.0, 363.0, 29.5, 22.0 ],
                                    "text": "- 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-63",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 536.0, 363.0, 29.5, 22.0 ],
                                    "text": "- 2"
                                }
                            },
                            {
                                "box": {
                                    "align": 1,
                                    "id": "obj-52",
                                    "items": [ 0, ",", 1, ",", 2, ",", 3, ",", 4, ",", 5, ",", 6, ",", 7, ",", 8, ",", 9, ",", 10 ],
                                    "maxclass": "umenu",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "int", "", "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 425.0, 520.0, 46.0, 22.0 ],
                                    "textjustification": 1
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-43",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 732.0, 687.0, 63.0, 22.0 ],
                                    "text": "s to-chuck"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-46",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 400.0, 616.0, 26.0, 20.0 ],
                                    "text": "off",
                                    "textjustification": 1
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-45",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 400.0, 650.0, 26.0, 20.0 ],
                                    "text": "~fx",
                                    "textjustification": 1
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-44",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 400.0, 633.0, 26.0, 20.0 ],
                                    "text": "fx",
                                    "textjustification": 1
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-37",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 499.0, 363.0, 29.5, 22.0 ],
                                    "text": "- 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-39",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 566.0, 424.0, 129.0, 22.0 ],
                                    "text": "= 1 effects/autotune.ck"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-35",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 481.0, 456.0, 76.0, 22.0 ],
                                    "text": "clear globals"
                                }
                            },
                            {
                                "box": {
                                    "bgcolor": [ 0.784314, 0.145098, 0.023529, 1.0 ],
                                    "bgcolor2": [ 0.2, 0.2, 0.2, 1.0 ],
                                    "bgfillcolor_angle": 270.0,
                                    "bgfillcolor_autogradient": 0.0,
                                    "bgfillcolor_color": [ 0.784314, 0.145098, 0.023529, 1.0 ],
                                    "bgfillcolor_color1": [ 0.784314, 0.145098, 0.023529, 1.0 ],
                                    "bgfillcolor_color2": [ 0.2, 0.2, 0.2, 1.0 ],
                                    "bgfillcolor_proportion": 0.5,
                                    "bgfillcolor_type": "gradient",
                                    "gradient": 1,
                                    "id": "obj-34",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 352.0, 456.0, 54.0, 22.0 ],
                                    "text": "clear vm"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-32",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 588.0, 485.0, 48.0, 22.0 ],
                                    "text": "reset id"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-21",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 482.0, 520.0, 66.0, 22.0 ],
                                    "text": "loglevel $1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-29",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 352.0, 520.0, 57.0, 22.0 ],
                                    "text": "loglevel"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-30",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 352.0, 424.0, 190.0, 22.0 ],
                                    "text": "replace 1 stk/honkeytonk-algo1.ck"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-27",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 537.0, 485.0, 31.0, 22.0 ],
                                    "text": "time"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-28",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 425.0, 485.0, 50.0, 22.0 ],
                                    "text": "chugins"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-24",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 352.0, 485.0, 41.0, 22.0 ],
                                    "text": "status"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-25",
                                    "lastchannelcount": 0,
                                    "maxclass": "live.gain~",
                                    "numinlets": 2,
                                    "numoutlets": 5,
                                    "orientation": 1,
                                    "outlettype": [ "signal", "signal", "", "float", "list" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 46.0, 620.0, 119.0, 36.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_longname": "live.gain~",
                                            "parameter_mmax": 6.0,
                                            "parameter_mmin": -70.0,
                                            "parameter_modmode": 3,
                                            "parameter_shortname": "live.gain~",
                                            "parameter_type": 0,
                                            "parameter_unitstyle": 4
                                        }
                                    },
                                    "showname": 0,
                                    "varname": "live.gain~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-20",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 46.0, 331.0, 92.0, 22.0 ],
                                    "text": "add test/sine.ck"
                                }
                            },
                            {
                                "box": {
                                    "automatic": 1,
                                    "id": "obj-19",
                                    "maxclass": "scope~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 231.0, 590.0, 125.5, 118.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-23",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 352.0, 363.0, 63.0, 22.0 ],
                                    "text": "remove 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-16",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 352.0, 392.0, 64.0, 22.0 ],
                                    "text": "remove all"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-12",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 419.0, 392.0, 71.0, 22.0 ],
                                    "text": "remove last"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-62",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 105.0, 479.0, 43.0, 22.0 ],
                                    "text": "run $1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-60",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 74.0, 364.0, 46.0, 20.0 ],
                                    "text": "refresh"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-58",
                                    "maxclass": "button",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 42.875, 362.0, 24.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-55",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 2,
                                            "revision": 2,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 91.0, 106.0, 640.0, 480.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-1",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 160.0, 66.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-53",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 50.0, 74.0, 58.0, 22.0 ],
                                                    "text": "loadbang"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-50",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "int" ],
                                                    "patching_rect": [ 50.0, 243.0, 150.0, 22.0 ],
                                                    "text": "conformpath max absolute"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-49",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 50.0, 210.0, 148.0, 22.0 ],
                                                    "text": "combine input ../examples"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-39",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 50.0, 308.0, 85.0, 22.0 ],
                                                    "text": "prepend prefix"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-30",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 50.0, 143.0, 32.0, 22.0 ],
                                                    "text": "path"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-28",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 50.0, 180.0, 67.0, 22.0 ],
                                                    "save": [ "#N", "thispatcher", ";", "#Q", "end", ";" ],
                                                    "text": "thispatcher"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-54",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 50.0, 389.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-30", 0 ],
                                                    "source": [ "obj-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-49", 0 ],
                                                    "source": [ "obj-28", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-28", 0 ],
                                                    "source": [ "obj-30", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-54", 0 ],
                                                    "source": [ "obj-39", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-50", 0 ],
                                                    "source": [ "obj-49", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-39", 0 ],
                                                    "source": [ "obj-50", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-30", 0 ],
                                                    "source": [ "obj-53", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 42.875, 392.0, 70.0, 22.0 ],
                                    "text": "p examples"
                                }
                            },
                            {
                                "box": {
                                    "autopopulate": 1,
                                    "depth": 2,
                                    "id": "obj-40",
                                    "items": [ "ai/features/centroid.ck", ",", "ai/features/chroma.ck", ",", "ai/features/features-combined.ck", ",", "ai/features/flux.ck", ",", "ai/features/flux0.ck", ",", "ai/features/kurtosis.ck", ",", "ai/features/mfcc-basic.ck", ",", "ai/features/mfcc-mean.ck", ",", "ai/features/rms.ck", ",", "ai/features/rolloff.ck", ",", "ai/features/rolloff2.ck", ",", "ai/features/sfm.ck", ",", "ai/features/zerox.ck", ",", "ai/genre-classify/feature-extract.ck", ",", "ai/genre-classify/genre-classify.ck", ",", "ai/genre-classify/x-validate.ck", ",", "ai/hmm/hmm-load.ck", ",", "ai/hmm/hmm-train.ck", ",", "ai/knn/knn-search.ck", ",", "ai/knn/knn2-classify.ck", ",", "ai/knn/knn2-search.ck", ",", "ai/mlp/mlp-manual.ck", ",", "ai/mlp/mlp.ck", ",", "ai/mlp/model-load.ck", ",", "ai/mlp/model-save.ck", ",", "ai/pca/pca.ck", ",", "ai/svm/svm-basic.ck", ",", "ai/wekinator/wekinator-basic.ck", ",", "ai/wekinator/wekinator-customize.ck", ",", "ai/wekinator/wekinator-import.ck", ",", "ai/word2vec/poem-i-feel.ck", ",", "ai/word2vec/poem-randomwalk.ck", ",", "ai/word2vec/poem-spew.ck", ",", "ai/word2vec/poem-ungenerate.ck", ",", "ai/word2vec/word2vec-basic.ck", ",", "ai/word2vec/word2vec-prompt.ck", ",", "analysis/autocorr.ck", ",", "analysis/concat.ck", ",", "analysis/dct.ck", ",", "analysis/fft.ck", ",", "analysis/fft1.ck", ",", "analysis/fft2.ck", ",", "analysis/fft3.ck", ",", "analysis/flip.ck", ",", "analysis/ifft.ck", ",", "analysis/ifft2.ck", ",", "analysis/ifft3.ck", ",", "analysis/paulstretch.ck", ",", "analysis/PitchTrack.ck", ",", "analysis/Sigmund.ck", ",", "analysis/tracking/harm.ck", ",", "analysis/tracking/pitch-fifth.ck", ",", "analysis/tracking/pitch-seventh.ck", ",", "analysis/tracking/pitch-third.ck", ",", "analysis/tracking/pitch-track.ck", ",", "analysis/tracking/Smacking.ck", ",", "analysis/tracking/Tracking.ck", ",", "analysis/win.ck", ",", "analysis/xcorr.ck", ",", "analysis/xsynth-stereo.ck", ",", "analysis/xsynth.ck", ",", "array/array_append.ck", ",", "array/array_argument.ck", ",", "array/array_assign.ck", ",", "array/array_associative.ck", ",", "array/array_capacity.ck", ",", "array/array_dynamic.ck", ",", "array/array_erase.ck", ",", "array/array_erase2.ck", ",", "array/array_mdim.ck", ",", "array/array_mmixed.ck", ",", "array/array_negative.ck", ",", "array/array_range.ck", ",", "array/array_resize.ck", ",", "array/array_reverse.ck", ",", "array/array_shuffle.ck", ",", "array/array_sort.ck", ",", "array/array_storage.ck", ",", "array/array_sub_assign.ck", ",", "array/array_ugens.ck", ",", "array/array_zero.ck", ",", "array/foreach-1.ck", ",", "array/foreach-2.ck", ",", "array/foreach-3.ck", ",", "array/foreach-4.ck", ",", "array/foreach-5.ck", ",", "array/foreach-6.ck", ",", "array/foreach-auto1.ck", ",", "array/foreach-auto2.ck", ",", "audiounit/00-list-audiounit.ck", ",", "audiounit/01-basic-effect.ck", ",", "audiounit/02-load-by-fourcc.ck", ",", "audiounit/03-parameters.ck", ",", "audiounit/04-dynamic-control.ck", ",", "audiounit/05-bypass.ck", ",", "audiounit/06-generator.ck", ",", "audiounit/07-midi-routing.ck", ",", "audiounit/07-midi-simple.ck", ",", "audiounit/07-midi.ck", ",", "audiounit/08-multiple-effects.ck", ",", "audiounit/09-switch-effects.ck", ",", "audiounit/10-live-input.ck", ",", "audiounit/11-parameter-sweep.ck", ",", "audiounit/12-parameter-by-name.ck", ",", "audiounit/13-presets.ck", ",", "audiounit/14-preset-by-name.ck", ",", "audiounit/myplugin.ck", ",", "basic/adc.ck", ",", "basic/adsr.ck", ",", "basic/alarm.ck", ",", "basic/args.ck", ",", "basic/bar.ck", ",", "basic/blit.ck", ",", "basic/blit2.ck", ",", "basic/blit3.ck", ",", "basic/blit4.ck", ",", "basic/chirp.ck", ",", "basic/chirp2.ck", ",", "basic/comb.ck", ",", "basic/curly++.ck", ",", "basic/curly.ck", ",", "basic/delay.ck", ",", "basic/delay2.ck", ",", "basic/demo0.ck", ",", "basic/demo1.ck", ",", "basic/demo2.ck", ",", "basic/demo3.ck", ",", "basic/doh.ck", ",", "basic/echo.ck", ",", "basic/envelope.ck", ",", "basic/envelope2.ck", ",", "basic/fm.ck", ",", "basic/fm2.ck", ",", "basic/fm3.ck", ",", "basic/foo.ck", ",", "basic/foo2.ck", ",", "basic/func.ck", ",", "basic/gain.ck", ",", "basic/i-robot.ck", ",", "basic/imp.ck", ",", "basic/infnan.ck", ",", "basic/larry++.ck", ",", "basic/larry.ck", ",", "basic/lfo.ck", ",", "basic/moe++.ck", ",", "basic/moe.ck", ",", "basic/noise-machine.ck", ",", "basic/oscillatronx.ck", ",", "basic/phasor.ck", ",", "basic/pulse.ck", ",", "basic/rec-auto-stereo.ck", ",", "basic/rec-auto.ck", ",", "basic/rec.ck", ",", "basic/ring.ck", ",", "basic/sndbuf.ck", ",", "basic/step.ck", ",", "basic/tick.ck", ",", "basic/tick2.ck", ",", "basic/unchuck.ck", ",", "basic/valueat.ck", ",", "basic/whirl.ck", ",", "basic/whole.ck", ",", "basic/wind.ck", ",", "basic/wind2.ck", ",", "basic/zerox.ck", ",", "class/constructors.ck", ",", "class/ctors-dtor.ck", ",", "class/destructor.ck", ",", "class/dinky.ck", ",", "class/inline-doc.ck", ",", "class/static-init.ck", ",", "class/super-1-simple.ck", ",", "class/super-2-skiplevel.ck", ",", "class/super-3-singlelevel.ck", ",", "class/super-4-multilevel.ck", ",", "class/try.ck", ",", "convrev/conv_rev.ck", ",", "convrev/conv_rev_adc.ck", ",", "convrev/ConvRev.ck", ",", "ctrl/ctrl_break.ck", ",", "ctrl/ctrl_break_nested.ck", ",", "ctrl/ctrl_continue.ck", ",", "ctrl/ctrl_do_until.ck", ",", "ctrl/ctrl_do_while.ck", ",", "ctrl/ctrl_for_loop.ck", ",", "ctrl/ctrl_foreach.ck", ",", "ctrl/ctrl_repeat.ck", ",", "ctrl/ctrl_sequencer.ck", ",", "ctrl/ctrl_until.ck", ",", "ctrl/ctrl_while.ck", ",", "deep/cage.ck", ",", "deep/chant.ck", ",", "deep/dither.ck", ",", "deep/dtmf.ck", ",", "deep/follower.ck", ",", "deep/golden.ck", ",", "deep/ks-chord.ck", ",", "deep/plu.ck", ",", "deep/plu2.ck", ",", "deep/plu3.ck", ",", "deep/room.ck", ",", "deep/say-chu.ck", ",", "deep/shepard.ck", ",", "deep/smb.ck", ",", "deep/thx.ck", ",", "deep/unclap.ck", ",", "deep/young.ck", ",", "effects/ABSaturator.ck", ",", "effects/autotune.ck", ",", "effects/Bitcrusher.ck", ",", "effects/chorus.ck", ",", "effects/ExpDelay.ck", ",", "effects/ExpEnv-modes.ck", ",", "effects/ExpEnv.ck", ",", "effects/FoldbackSaturator-index.ck", ",", "effects/FoldbackSaturator-threshold.ck", ",", "effects/GVerb.ck", ",", "effects/KasFilter-demo.ck", ",", "effects/pitch-shift.ck", ",", "effects/PowerADSR-feedback-beatings.ck", ",", "effects/PowerADSR.ck", ",", "effects/reverb.ck", ",", "effects/Spectacle.ck", ",", "effects/WinFuncEnv.ck", ",", "event/broadcast.ck", ",", "event/event-extend.ck", ",", "event/event-extend2.ck", ",", "event/event-x-bpm-1.ck", ",", "event/event-x-bpm-2.ck", ",", "event/signal.ck", ",", "event/signal4.ck", ",", "extend/chugen.ck", ",", "extend/chugraph.ck", ",", "fauck/clarinet.ck", ",", "fauck/compressor.ck", ",", "fauck/crybaby.ck", ",", "fauck/distortion.ck", ",", "fauck/fau.ck", ",", "fauck/fauReverb.ck", ",", "fauck/file-playback.ck", ",", "fauck/flanger.ck", ",", "fauck/flute.ck", ",", "fauck/noise.ck", ",", "fauck/phaser.ck", ",", "fauck/polyphony-simple.ck", ",", "fauck/polyphony.ck", ",", "fauck/reverb.ck", ",", "fauck/sidechain-compressor.ck", ",", "fauck/smcAdvancedExample.ck", ",", "fauck/string.ck", ",", "fauck/test-import.ck", ",", "fauck/test.ck", ",", "fauck/vocoder.ck", ",", "fauck/wah.ck", ",", "filter/bpf.ck", ",", "filter/brf.ck", ",", "filter/dcblocker.ck", ",", "filter/Elliptic-help.ck", ",", "filter/FIR-convolve-homer.ck", ",", "filter/FIR-greyhole-down-up-decimate.ck", ",", "filter/FIR-sinc-explicit.ck", ",", "filter/hpf.ck", ",", "filter/KasFilter.ck", ",", "filter/lpf.ck", ",", "filter/Multicomb.ck", ",", "filter/resonz.ck", ",", "filter/rhpf.ck", ",", "filter/rlpf.ck", ",", "filter/WPDiodeLadder.ck", ",", "filter/WPKorg35.ck", ",", "fluidsynth/fluidsynth-help.ck", ",", "fluidsynth/fluidsynth-pitchbend.ck", ",", "fluidsynth/FluidSynth-play.ck", ",", "fluidsynth/fluidsynth-test.ck", ",", "fluidsynth/fluidsynth-tuning.ck", ",", "func/func_doozey.ck", ",", "func/func_obj_arg.ck", ",", "func/func_overload.ck", ",", "func/func_overload_member.ck", ",", "func/func_overload_multi.ck", ",", "func/func_recursion.ck", ",", "func/func_void.ck", ",", "hanoi/hanoi++.ck", ",", "hanoi/hanoi.ck", ",", "hanoi/hanoi2.ck", ",", "hanoi/hanoi3.ck", ",", "hid/gametra.ck", ",", "hid/joy-fm.ck", ",", "hid/joy-noise.ck", ",", "hid/joy-shake.ck", ",", "hid/joy.ck", ",", "hid/kb.ck", ",", "hid/kbhit/clix.ck", ",", "hid/kbhit/clix2.ck", ",", "hid/kbhit/clix3.ck", ",", "hid/kbhit/kbhit.ck", ",", "hid/kbhit/kbhit2.ck", ",", "hid/keyboard-organ.ck", ",", "hid/mouse-abs.ck", ",", "hid/mouse-cursor.ck", ",", "hid/mouse-fm.ck", ",", "hid/mouse.ck", ",", "hid/tilt.ck", ",", "import/Foo.ck", ",", "import/import-test-1.ck", ",", "import/import-test-1e.ck", ",", "import/import-test-2.ck", ",", "import/import-test-3.ck", ",", "io/chout.ck", ",", "io/read-byte.ck", ",", "io/read-float.ck", ",", "io/read-int.ck", ",", "io/read-line.ck", ",", "io/read-str.ck", ",", "io/read-tokens.ck", ",", "io/read-wav-raw.ck", ",", "io/seek.ck", ",", "io/write-auto.ck", ",", "io/write-byte.ck", ",", "io/write.ck", ",", "io/write2.ck", ",", "line/basic.ck", ",", "line/multi_ramp.ck", ",", "line/tests/Assert.ck", ",", "line/tests/line_test.ck", ",", "line/tests/run_test.ck", ",", "line/tremolo.ck", ",", "link/basic_metronome.ck", ",", "link/drum_machine.ck", ",", "link/latency_test.ck", ",", "link/quantum_sync.ck", ",", "link/sequencer.ck", ",", "link/tempo_control.ck", ",", "machine/crash.ck", ",", "machine/eval-global.ck", ",", "machine/eval.ck", ",", "machine/intsize.ck", ",", "machine/is-realtime.ck", ",", "machine/machine-help.ck", ",", "machine/machine-shred.ck", ",", "machine/platform.ck", ",", "machine/test1.ck", ",", "machine/test2.ck", ",", "machine/version.ck", ",", "math/int-dist.ck", ",", "math/map.ck", ",", "math/math-help.ck", ",", "math/maybe.ck", ",", "math/randomize.ck", ",", "math/spherical-harmonics.ck", ",", "max/amen.ck", ",", "max/event.ck", ",", "max/fauverb.ck", ",", "max/globals.ck", ",", "max/max_buffer.ck", ",", "max/max_buffer_play.ck", ",", "max/max_clock.ck", ",", "max/max_clock_check.ck", ",", "max/max_in.ck", ",", "max/max_send.ck", ",", "max/max_send_once.ck", ",", "max/max_send_receive.ck", ",", "max/song.ck", ",", "max/test.ck", ",", "max/test3.ck", ",", "max/warp.ck", ",", "midi/gomidi.ck", ",", "midi/gomidi2.ck", ",", "midi/midifile-play.ck", ",", "midi/midiout.ck", ",", "midi/midiout2.ck", ",", "midi/polyfony.ck", ",", "midi/polyfony2.ck", ",", "multi/i.ck", ",", "multi/n.ck", ",", "multi/we-robot.ck", ",", "oper/oper_arith_chuck.ck", ",", "oper/oper_assign.ck", ",", "oper/oper_logic.ck", ",", "oper/oper_post_inc.ck", ",", "oper/oper_pre_inc.ck", ",", "oper/overload_class.ck", ",", "oper/overload_gru.ck", ",", "oper/overload_overview.ck", ",", "oper/overload_pre_post.ck", ",", "oper/overload_public.ck", ",", "osc/multi-msg/r-multi-msg.ck", ",", "osc/multi-msg/s-multi-msg.ck", ",", "osc/multicast/r.ck", ",", "osc/multicast/s-multicast.ck", ",", "osc/one2many/r.ck", ",", "osc/one2many/s-sender.ck", ",", "osc/osc-dump.ck", ",", "osc/r.ck", ",", "osc/r2.ck", ",", "osc/s.ck", ",", "osc/utilities/midi2osc-r.ck", ",", "osc/utilities/midi2osc-s.ck", ",", "osc/wildcards/r-wildcards.ck", ",", "osc/wildcards/s-multi.ck", ",", "otf/otf_01.ck", ",", "otf/otf_02.ck", ",", "otf/otf_03.ck", ",", "otf/otf_04.ck", ",", "otf/otf_05.ck", ",", "otf/otf_06.ck", ",", "otf/otf_07.ck", ",", "serial/byte.ck", ",", "serial/bytes.ck", ",", "serial/ints-ascii.ck", ",", "serial/ints-bin.ck", ",", "serial/lines.ck", ",", "serial/list.ck", ",", "serial/write-bytes.ck", ",", "serial/write.ck", ",", "shred/ancestor.ck", ",", "shred/dir.ck", ",", "shred/machine.ck", ",", "shred/parent.ck", ",", "shred/powerup.ck", ",", "shred/spork.ck", ",", "shred/spork2-exit.ck", ",", "shred/spork2-remove.ck", ",", "shred/spork2.ck", ",", "spatial/ambisonic-encoding.ck", ",", "spatial/AmbPan3-CCRMA.ck", ",", "spatial/Pan4.ck", ",", "spatial/Pan8.ck", ",", "special/Dyno-compress.ck", ",", "special/Dyno-duck.ck", ",", "special/Dyno-limit.ck", ",", "special/Gen10-test.ck", ",", "special/Gen17-test.ck", ",", "special/Gen5-test.ck", ",", "special/Gen7-test.ck", ",", "special/Gen9-test.ck", ",", "special/GenX-CurveTable-test.ck", ",", "special/GenX-WarpTable-test.ck", ",", "special/LiSa-load-classic.ck", ",", "special/LiSa-load.ck", ",", "special/LiSa-munger1.ck", ",", "special/LiSa-munger2.ck", ",", "special/LiSa-munger3.ck", ",", "special/LiSa-simplelooping.ck", ",", "special/LiSa-stereo.ck", ",", "special/LiSa-track1.ck", ",", "special/LiSa-track2.ck", ",", "special/LiSa-track3.ck", ",", "special/LiSa-track4.ck", ",", "special/LiSa-track5.ck", ",", "special/LiSa-trigger.ck", ",", "special/Mesh2D.ck", ",", "special/readme-GenX.ck", ",", "special/readme-LiSa1.ck", ",", "special/readme-LiSa2.ck", ",", "special/scream-o-matic/scream-o-matic.ck", ",", "special/twilight/twilight-granular-kb-interp.ck", ",", "special/twilight/twilight-granular-kb.ck", ",", "stereo/array.ck", ",", "stereo/curly2.ck", ",", "stereo/larry2.ck", ",", "stereo/moe2.ck", ",", "stereo/powerup2.ck", ",", "stereo/stereo-noise.ck", ",", "stereo/ugen-array.ck", ",", "stk/band-o-matic.ck", ",", "stk/bandedwg.ck", ",", "stk/bandedwg2.ck", ",", "stk/blowbotl.ck", ",", "stk/blowbotl2.ck", ",", "stk/blowhole.ck", ",", "stk/blowhole2.ck", ",", "stk/bowed.ck", ",", "stk/bowed2.ck", ",", "stk/brass.ck", ",", "stk/brass2.ck", ",", "stk/clarinet.ck", ",", "stk/clarinet2.ck", ",", "stk/flute.ck", ",", "stk/frenchrn-algo2.ck", ",", "stk/hevymetl-algo3.ck", ",", "stk/hevymetl-dance-now.ck", ",", "stk/hevymetl-trumpet-algo3.ck", ",", "stk/honkeytonk-algo1.ck", ",", "stk/honkeytonk-algo3.ck", ",", "stk/jacobass-algo1.ck", ",", "stk/krstlchr-algo7.ck", ",", "stk/mand-o-matic-simple.ck", ",", "stk/mand-o-matic.ck", ",", "stk/mandolin.ck", ",", "stk/modalbar.ck", ",", "stk/modalbar2.ck", ",", "stk/mode-o-matic.ck", ",", "stk/mode-o-test.ck", ",", "stk/modulate.ck", ",", "stk/moog.ck", ",", "stk/moog2.ck", ",", "stk/moogie.ck", ",", "stk/nylon-guitar-algo1.ck", ",", "stk/rhodey-song.ck", ",", "stk/rhodey.ck", ",", "stk/saxofony.ck", ",", "stk/shake-cycle.ck", ",", "stk/shake-o-matic.ck", ",", "stk/sitar.ck", ",", "stk/stif-o-karp.ck", ",", "stk/stifkarp.ck", ",", "stk/subnoise-audio.ck", ",", "stk/subnoise-control.ck", ",", "stk/tubebell-algo5.ck", ",", "stk/voic-o-form.ck", ",", "stk/wurley.ck", ",", "stk/wurley2.ck", ",", "stk/wurley3.ck", ",", "stk/wvout-24bit.ck", ",", "string/escape.ck", ",", "string/readline.ck", ",", "string/replace.ck", ",", "string/strops.ck", ",", "string/strops2.ck", ",", "string/token.ck", ",", "string/tostr.ck", ",", "test/args.ck", ",", "test/callback.ck", ",", "test/global-event.ck", ",", "test/global-event2.ck", ",", "test/help_features.ck", ",", "test/karplus-str.ck", ",", "test/local-event.ck", ",", "test/sine.ck", ",", "test/sync.ck", ",", "test/tap_test.ck", ",", "test/tap_test2.ck", ",", "test/textbox.ck", ",", "test/warpbuf_mp3.ck", ",", "time/time_operations.ck", ",", "time/time_types.ck", ",", "type/polymorph.ck", ",", "type/type_analysis.ck", ",", "type/type_auto.ck", ",", "type/type_object.ck", ",", "type/type_primitives.ck", ",", "type/type_query.ck", ",", "type/type_type.ck", ",", "util/help.ck", ",", "util/status.ck", ",", "vector/interpolate.ck", ",", "vector/vec2.ck", ",", "vector/vec3.ck", ",", "vector/vec4.ck", ",", "vector/vecs-cast.ck", ",", "warpbuf/warpbuf_advanced.ck", ",", "warpbuf/warpbuf_basic.ck", ",", "warpbuf/warpbuf_no_warp_file.ck", ",", "warpbuf/warpbuf_silent.ck" ],
                                    "maxclass": "umenu",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "int", "", "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 42.875, 428.0, 143.25, 22.0 ],
                                    "prefix": "Package:/chuck-max/examples/",
                                    "types": ".ck"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 145.0, 331.0, 92.0, 22.0 ],
                                    "text": "+ basic/echo.ck"
                                }
                            },
                            {
                                "box": {
                                    "bgcolor": [ 0.784314, 0.145098, 0.023529, 1.0 ],
                                    "bgcolor2": [ 0.2, 0.2, 0.2, 1.0 ],
                                    "bgfillcolor_angle": 270.0,
                                    "bgfillcolor_autogradient": 0.0,
                                    "bgfillcolor_color": [ 0.784314, 0.145098, 0.023529, 1.0 ],
                                    "bgfillcolor_color1": [ 0.784314, 0.145098, 0.023529, 1.0 ],
                                    "bgfillcolor_color2": [ 0.2, 0.2, 0.2, 1.0 ],
                                    "bgfillcolor_proportion": 0.5,
                                    "bgfillcolor_type": "gradient",
                                    "gradient": 1,
                                    "id": "obj-6",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 425.0, 456.0, 35.0, 22.0 ],
                                    "text": "reset"
                                }
                            },
                            {
                                "box": {
                                    "disabled": [ 0, 0, 0 ],
                                    "id": "obj-41",
                                    "itemtype": 0,
                                    "maxclass": "radiogroup",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 377.0, 618.0, 18.0, 50.0 ],
                                    "size": 3,
                                    "value": 0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-36",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "signal" ],
                                    "patching_rect": [ 377.0, 679.0, 57.0, 22.0 ],
                                    "text": "gate~ 2"
                                }
                            },
                            {
                                "box": {
                                    "args": [ "@module", 3, "@vol", -99 ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-26",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "demosound.maxpat",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 441.0, 588.0, 225.0, 95.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-11",
                                    "linecount": 4,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 130.25, 362.0, 190.0, 60.0 ],
                                    "text": "You can run multiple 'shreds' or audio processes concurrently. Just hit bang more than once and remove and replace by index."
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontsize": 14.0,
                                    "id": "obj-8",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 16.0, 8.0, 417.0, 22.0 ],
                                    "text": "chuck~ : the ChucK audio programming language in Max"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 44.0, 456.0, 27.5, 20.0 ],
                                    "text": "run"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "button",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 46.0, 477.0, 24.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "ezdac~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 46.0, 663.0, 45.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Verdana",
                                    "fontsize": 10.0,
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 3,
                                    "outlettype": [ "signal", "signal", "" ],
                                    "patching_rect": [ 46.0, 590.0, 119.0, 21.0 ],
                                    "text": "chuck~ 2 max/test.ck",
                                    "varname": "chuck-1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-114", 0 ],
                                    "source": [ "obj-1", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-19", 1 ],
                                    "hidden": 1,
                                    "order": 0,
                                    "source": [ "obj-1", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-19", 0 ],
                                    "hidden": 1,
                                    "order": 0,
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-25", 1 ],
                                    "order": 1,
                                    "source": [ "obj-1", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-25", 0 ],
                                    "order": 1,
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-13", 0 ],
                                    "source": [ "obj-110", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-87", 0 ],
                                    "source": [ "obj-113", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-12", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-43", 0 ],
                                    "source": [ "obj-13", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-43", 0 ],
                                    "midpoints": [ 762.5, 529.3125, 741.36328125, 529.3125, 741.36328125, 684.0, 741.5, 684.0 ],
                                    "source": [ "obj-14", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-43", 0 ],
                                    "midpoints": [ 762.5, 626.4609375, 741.5, 626.4609375 ],
                                    "source": [ "obj-15", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-16", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-20", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-21", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-22", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-23", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-24", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 1 ],
                                    "source": [ "obj-25", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-25", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-36", 1 ],
                                    "source": [ "obj-26", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-27", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-28", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-29", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-30", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-31", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-32", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-33", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-34", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-35", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 1 ],
                                    "hidden": 1,
                                    "order": 0,
                                    "source": [ "obj-36", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "order": 1,
                                    "source": [ "obj-36", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-25", 1 ],
                                    "hidden": 1,
                                    "order": 0,
                                    "source": [ "obj-36", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-25", 0 ],
                                    "hidden": 1,
                                    "order": 1,
                                    "source": [ "obj-36", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-37", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-38", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-39", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-62", 0 ],
                                    "source": [ "obj-40", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-36", 0 ],
                                    "source": [ "obj-41", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-42", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-47", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-48", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-49", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-50", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-14", 0 ],
                                    "source": [ "obj-51", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-52", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-21", 0 ],
                                    "source": [ "obj-52", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "source": [ "obj-53", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-40", 0 ],
                                    "source": [ "obj-55", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-55", 0 ],
                                    "source": [ "obj-58", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "midpoints": [ 114.5, 526.0, 55.5, 526.0 ],
                                    "source": [ "obj-62", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-63", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-64", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-65", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-66", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-69", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-70", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-71", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "source": [ "obj-72", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-79", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-79", 0 ],
                                    "source": [ "obj-80", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-79", 0 ],
                                    "midpoints": [ 582.5, 63.0, 352.5, 63.0 ],
                                    "source": [ "obj-82", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-79", 0 ],
                                    "midpoints": [ 621.5, 63.0, 352.5, 63.0 ],
                                    "source": [ "obj-84", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-79", 0 ],
                                    "midpoints": [ 676.5, 63.0, 352.5, 63.0 ],
                                    "source": [ "obj-86", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "midpoints": [ 29.5, 576.0, 55.5, 576.0 ],
                                    "source": [ "obj-87", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "source": [ "obj-9", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 116.0, 144.0, 45.0, 22.0 ],
                    "text": "p main"
                }
            },
            {
                "box": {
                    "id": "obj-3",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 2,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 0.0, 26.0, 878.0, 718.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "id": "t",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 15.0, 960.0, 33.0 ],
                                    "text": "ChucK classes for talking to Max, defined by chuck~. Turn on audio at the bottom, then click an 'add' message. 'removeall' stops the demos. Sources: examples/max/. Messages reach chuck~ through [s #0-max-classes]; replies arrive as 'msg <name> <value>' on the data outlet."
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "h1",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 55.0, 225.0, 20.0 ],
                                    "text": "1. Host.msg: ChucK to Max"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-send1",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 77.0, 225.0, 22.0 ],
                                    "text": "add max/max_send.ck"
                                }
                            },
                            {
                                "box": {
                                    "id": "d1",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 105.0, 241.0, 47.0 ],
                                    "text": "Host.msg(\"freq\", f) outputs 'msg freq <f>'; a string, a float[] or no value also work. The demo picks a random pitch every 250 ms."
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "h2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 260.0, 55.0, 225.0, 20.0 ],
                                    "text": "2. HostIn, HostMsg: Max to ChucK"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-in",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 260.0, 77.0, 225.0, 22.0 ],
                                    "text": "add max/max_in.ck"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-n1",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 260.0, 103.0, 225.0, 22.0 ],
                                    "text": "msg note 60 0.8"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-n2",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 260.0, 129.0, 225.0, 22.0 ],
                                    "text": "msg note 64 0.5 legato"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-off",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 260.0, 155.0, 225.0, 22.0 ],
                                    "text": "msg off"
                                }
                            },
                            {
                                "box": {
                                    "id": "d2",
                                    "linecount": 4,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 260.0, 183.0, 234.0, 60.0 ],
                                    "text": "A HostIn broadcasts on each 'msg <name> ...' whose name it was given with addAddress(). recv() fills a HostMsg. Replies: msg got <pitch>."
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "h3",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 500.0, 55.0, 225.0, 20.0 ],
                                    "text": "3. HostClock: the Max transport"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-clock",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 500.0, 77.0, 225.0, 22.0 ],
                                    "text": "add max/max_clock.ck"
                                }
                            },
                            {
                                "box": {
                                    "id": "tog",
                                    "maxclass": "toggle",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 500.0, 107.0, 24.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "c-tog",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 528.0, 109.0, 40.0, 20.0 ],
                                    "text": "play"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "tempo",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 575.0, 108.0, 50.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "tempo-m",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 575.0, 134.0, 60.0, 22.0 ],
                                    "text": "tempo $1"
                                }
                            },
                            {
                                "box": {
                                    "id": "seek",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 645.0, 134.0, 30.0, 22.0 ],
                                    "text": "0"
                                }
                            },
                            {
                                "box": {
                                    "id": "c-seek",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 678.0, 134.0, 50.0, 20.0 ],
                                    "text": "seek"
                                }
                            },
                            {
                                "box": {
                                    "id": "transport",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 9,
                                    "outlettype": [ "int", "int", "float", "float", "float", "", "int", "float", "" ],
                                    "patching_rect": [ 500.0, 168.0, 70.0, 22.0 ],
                                    "text": "transport"
                                }
                            },
                            {
                                "box": {
                                    "id": "d3",
                                    "linecount": 4,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 500.0, 196.0, 225.0, 60.0 ],
                                    "text": "HostClock reads the global transport each block. The demo clicks on each beat, accent on beat 1. Replies: msg beat <n>."
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "h4",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 740.0, 55.0, 225.0, 20.0 ],
                                    "text": "4. HostBuffer, HostBufPlay: buffer~"
                                }
                            },
                            {
                                "box": {
                                    "id": "buf",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "float", "bang" ],
                                    "patching_rect": [ 740.0, 77.0, 120.0, 22.0 ],
                                    "text": "buffer~ ckbuf 1000"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-write",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 740.0, 105.0, 225.0, 22.0 ],
                                    "text": "add max/max_buffer.ck"
                                }
                            },
                            {
                                "box": {
                                    "id": "n-m-write",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 746.0, 127.0, 219.0, 20.0 ],
                                    "text": "HostBuffer: writes a 220 Hz tone"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-play",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 740.0, 153.0, 225.0, 22.0 ],
                                    "text": "add max/max_buffer_play.ck"
                                }
                            },
                            {
                                "box": {
                                    "id": "n-m-play",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 746.0, 175.0, 219.0, 20.0 ],
                                    "text": "HostBufPlay: loops ckbuf"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-r1",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 740.0, 201.0, 75.0, 22.0 ],
                                    "text": "msg rate 0.5"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-r2",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 816.0, 201.0, 65.0, 22.0 ],
                                    "text": "msg rate 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-r3",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 882.0, 201.0, 69.0, 22.0 ],
                                    "text": "msg rate -1"
                                }
                            },
                            {
                                "box": {
                                    "id": "d4",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 740.0, 229.0, 225.0, 33.0 ],
                                    "text": "Double-click buffer~ to see what ChucK wrote. Replies: msg written <frames>."
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "h5",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 290.0, 300.0, 20.0 ],
                                    "text": "5. Stop"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-rm",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 312.0, 80.0, 22.0 ],
                                    "text": "removeall"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-reset",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 110.0, 312.0, 50.0, 22.0 ],
                                    "text": "reset"
                                }
                            },
                            {
                                "box": {
                                    "id": "d5",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 170.0, 312.0, 400.0, 20.0 ],
                                    "text": "Classes survive reset: chuck~ binds them in the global namespace."
                                }
                            },
                            {
                                "box": {
                                    "id": "m-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 360.0, 130.0, 22.0 ],
                                    "text": "s #0-max-classes"
                                }
                            },
                            {
                                "box": {
                                    "id": "recv",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 400.0, 130.0, 22.0 ],
                                    "text": "r #0-max-classes"
                                }
                            },
                            {
                                "box": {
                                    "id": "ck",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 3,
                                    "outlettype": [ "signal", "signal", "" ],
                                    "patching_rect": [ 20.0, 434.0, 200.0, 22.0 ],
                                    "text": "chuck~ 2",
                                    "varname": "chuck-2"
                                }
                            },
                            {
                                "box": {
                                    "id": "dac",
                                    "maxclass": "ezdac~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 476.0, 45.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "c-dac",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 524.0, 80.0, 20.0 ],
                                    "text": "Audio out"
                                }
                            },
                            {
                                "box": {
                                    "id": "route",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 260.0, 476.0, 70.0, 22.0 ],
                                    "text": "route msg"
                                }
                            },
                            {
                                "box": {
                                    "id": "route2",
                                    "maxclass": "newobj",
                                    "numinlets": 5,
                                    "numoutlets": 5,
                                    "outlettype": [ "", "", "", "", "" ],
                                    "patching_rect": [ 260.0, 510.0, 260.0, 22.0 ],
                                    "text": "route freq got beat written"
                                }
                            },
                            {
                                "box": {
                                    "id": "print",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 540.0, 510.0, 80.0, 22.0 ],
                                    "text": "print MSG"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "v-freq",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 260.0, 544.0, 55.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "c-freq",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 260.0, 568.0, 60.0, 20.0 ],
                                    "text": "freq"
                                }
                            },
                            {
                                "box": {
                                    "id": "v-got",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 325.0, 544.0, 55.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "c-got",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 325.0, 568.0, 60.0, 20.0 ],
                                    "text": "got"
                                }
                            },
                            {
                                "box": {
                                    "id": "v-beat",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 390.0, 544.0, 55.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "c-beat",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 390.0, 568.0, 60.0, 20.0 ],
                                    "text": "beat"
                                }
                            },
                            {
                                "box": {
                                    "id": "v-written",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 455.0, 544.0, 55.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "c-written",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 455.0, 568.0, 60.0, 20.0 ],
                                    "text": "written"
                                }
                            },
                            {
                                "box": {
                                    "id": "f1",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 610.0, 910.0, 33.0 ],
                                    "text": "Each class is per chuck~ instance: two chuck~ objects keep separate HostIn queues and buffer~ references. Host.sendBang/Float/Symbol/List are the exception: receive names are shared by the whole Max process, so two chuck~ objects sending to 'freq' reach the same [receive freq]. See source/docs/dev/bind.md for limits and lifecycle."
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "dac", 1 ],
                                    "source": [ "ck", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "dac", 0 ],
                                    "source": [ "ck", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "route", 0 ],
                                    "source": [ "ck", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "m-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "m-clock", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "m-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "m-in", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "m-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "m-n1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "m-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "m-n2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "m-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "m-off", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "m-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "m-play", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "m-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "m-r1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "m-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "m-r2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "m-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "m-r3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "m-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "m-reset", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "m-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "m-rm", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "m-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "m-send1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "m-send", 0 ],
                                    "hidden": 1,
                                    "source": [ "m-write", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ck", 0 ],
                                    "source": [ "recv", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "print", 0 ],
                                    "order": 0,
                                    "source": [ "route", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "route2", 0 ],
                                    "order": 1,
                                    "source": [ "route", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "v-beat", 0 ],
                                    "source": [ "route2", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "v-freq", 0 ],
                                    "source": [ "route2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "v-got", 0 ],
                                    "source": [ "route2", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "v-written", 0 ],
                                    "source": [ "route2", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "transport", 1 ],
                                    "source": [ "seek", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "tempo-m", 0 ],
                                    "source": [ "tempo", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "transport", 0 ],
                                    "source": [ "tempo-m", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "transport", 0 ],
                                    "source": [ "tog", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 116.0, 234.0, 90.0, 22.0 ],
                    "text": "p max-classes"
                }
            },
            {
                "box": {
                    "id": "obj-shreds",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 2,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 0.0, 26.0, 878.0, 718.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "id": "t",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 15.0, 814.0, 47.0 ],
                                    "text": "Shreds by name, and listing them. Turn on audio at the bottom. 'addcode' and 'replacecode' are 'add' and 'replace' for code: the shred is named <name> instead of <compiled.code>. The data outlet reports 'shred add <id> <name>' and 'shred remove <id>'; 'shreds dump' answers with every shred."
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "h1",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 70.0, 400.0, 20.0 ],
                                    "text": "1. Named code shreds"
                                }
                            },
                            {
                                "box": {
                                    "id": "a1",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 92.0, 520.0, 22.0 ],
                                    "text": "addcode drone.ck \"TriOsc t => dac; 110 => t.freq; 0.1 => t.gain; 1::hour => now;\""
                                }
                            },
                            {
                                "box": {
                                    "id": "a2",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 122.0, 520.0, 22.0 ],
                                    "text": "replacecode 1 drone.ck \"TriOsc t => dac; 165 => t.freq; 0.1 => t.gain; 1::hour => now;\""
                                }
                            },
                            {
                                "box": {
                                    "id": "n2",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 550.0, 122.0, 316.0, 33.0 ],
                                    "text": "replaces shred 1 (use the id from 'shred add'); the id stays"
                                }
                            },
                            {
                                "box": {
                                    "id": "a3",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 152.0, 120.0, 22.0 ],
                                    "text": "remove 1"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "h2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 190.0, 400.0, 20.0 ],
                                    "text": "2. List shreds"
                                }
                            },
                            {
                                "box": {
                                    "id": "d1",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 212.0, 100.0, 22.0 ],
                                    "text": "shreds dump"
                                }
                            },
                            {
                                "box": {
                                    "id": "n3",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 130.0, 212.0, 668.0, 33.0 ],
                                    "text": "replies 'shred dump <id> <name> <elapsed> ...', one triple per shred, elapsed in seconds of VM time. ck_shreds polls with it."
                                }
                            },
                            {
                                "box": {
                                    "id": "d2",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 250.0, 80.0, 22.0 ],
                                    "text": "removeall"
                                }
                            },
                            {
                                "box": {
                                    "id": "ck",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 3,
                                    "outlettype": [ "signal", "signal", "" ],
                                    "patching_rect": [ 20.0, 300.0, 160.0, 22.0 ],
                                    "text": "chuck~ 2",
                                    "varname": "chuck-3"
                                }
                            },
                            {
                                "box": {
                                    "id": "dac",
                                    "maxclass": "ezdac~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 340.0, 45.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "route",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 260.0, 340.0, 80.0, 22.0 ],
                                    "text": "route shred"
                                }
                            },
                            {
                                "box": {
                                    "id": "print",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 260.0, 374.0, 90.0, 22.0 ],
                                    "text": "print SHRED"
                                }
                            },
                            {
                                "box": {
                                    "id": "f",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 420.0, 860.0, 20.0 ],
                                    "text": "ck_code (an editor box) and ck_shreds (a shred table) are built on these messages; see their help files."
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "ck", 0 ],
                                    "source": [ "a1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ck", 0 ],
                                    "source": [ "a2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ck", 0 ],
                                    "source": [ "a3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "dac", 1 ],
                                    "source": [ "ck", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "dac", 0 ],
                                    "source": [ "ck", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "route", 0 ],
                                    "source": [ "ck", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ck", 0 ],
                                    "source": [ "d1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ck", 0 ],
                                    "source": [ "d2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "print", 0 ],
                                    "source": [ "route", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 226.0, 234.0, 70.0, 22.0 ],
                    "text": "p shreds"
                }
            }
        ],
        "lines": [],
        "parameters": {
            "obj-1::obj-110": [ "live.dial[2]", "live.dial", 0 ],
            "obj-1::obj-25": [ "live.gain~", "live.gain~", 0 ],
            "obj-1::obj-26::obj-21::obj-6": [ "live.tab[3]", "live.tab[1]", 0 ],
            "obj-1::obj-26::obj-35": [ "[5]", "Level", 0 ],
            "obj-1::obj-51": [ "live.dial[3]", "live.dial", 0 ],
            "obj-1::obj-53": [ "live.dial[4]", "live.dial", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}