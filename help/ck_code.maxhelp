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
        "rect": [ 100.0, 100.0, 959.0, 677.0 ],
        "showrootpatcherontab": 0,
        "showontab": 0,
        "boxes": [
            {
                "box": {
                    "id": "tab-basic",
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
                        "rect": [ 100.0, 126.0, 959.0, 651.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontsize": 16.0,
                                    "id": "title",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 15.0, 700.0, 24.0 ],
                                    "text": "ck_code : a ChucK editor box for chuck~"
                                }
                            },
                            {
                                "box": {
                                    "id": "desc",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 45.0, 806.0, 47.0 ],
                                    "text": "Turn on audio, click into the editor and press Cmd-Shift-Return. ck_code sends 'addcode <name> <code>', 'replacecode <id> <name> <code>' and 'remove <id>' to chuck~. It learns which shreds it owns from chuck~'s reply outlet, which must be connected back into its inlet. The title bar counts them."
                                }
                            },
                            {
                                "box": {
                                    "ck_code_caret": 0,
                                    "ck_code_scroll": 0.0,
                                    "ck_code_text": "// cmd-shift-ret: add as a new shred\nSinOsc s => ADSR e => dac;\ne.set(5::ms, 80::ms, 0.2, 200::ms);\n0.3 => s.gain;\n[60, 63, 67, 70, 72] @=> int notes[];\nwhile (true) {\n    Std.mtof(notes[Math.random2(0, 4)]) => s.freq;\n    e.keyOn();\n    150::ms => now;\n    e.keyOff();\n    100::ms => now;\n}\n",
                                    "file": "",
                                    "id": "ed",
                                    "maxclass": "ck_code",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 25.0, 150.0, 520.0, 300.0 ],
                                    "shredname": ""
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "keys-h",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 559.0, 150.0, 336.0, 20.0 ],
                                    "text": "Keys (click into the editor first; Ctrl for Cmd on Windows)"
                                }
                            },
                            {
                                "box": {
                                    "id": "keys",
                                    "linecount": 13,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 559.0, 172.0, 336.0, 181.0 ],
                                    "text": "Cmd-Shift-Return: add the selection, else the buffer, as a new shred\n\nCmd-Return: add the selection, else the top-level statements on the caret's line\n\nShift-Return: add the selection, else the caret's line\n\nCmd-\\: replace this box's latest shred\n\nCmd-Backspace: remove this box's latest shred\n\nTab: complete a word; Shift-Tab: outdent\n\nCmd-Z / Cmd-Shift-Z: undo / redo\n\nRight-click: save to or load from a .ck file"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "msgs-h",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 206.0, 106.0, 203.0, 20.0 ],
                                    "text": "The same actions as messages"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-add",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 25.0, 105.0, 40.0, 22.0 ],
                                    "text": "add"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-rep",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 70.0, 105.0, 56.0, 22.0 ],
                                    "text": "replace"
                                }
                            },
                            {
                                "box": {
                                    "id": "m-rm",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 135.0, 105.0, 56.0, 22.0 ],
                                    "text": "remove"
                                }
                            },
                            {
                                "box": {
                                    "id": "ck",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 3,
                                    "outlettype": [ "signal", "signal", "" ],
                                    "patching_rect": [ 25.0, 480.0, 160.0, 22.0 ],
                                    "text": "chuck~ 2",
                                    "varname": "chuck-4"
                                }
                            },
                            {
                                "box": {
                                    "id": "dac",
                                    "maxclass": "ezdac~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25.0, 520.0, 45.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "dac-c",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 77.0, 535.0, 74.0, 20.0 ],
                                    "text": "audio on/off"
                                }
                            },
                            {
                                "box": {
                                    "id": "route",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 218.0, 519.0, 80.0, 22.0 ],
                                    "text": "route shred"
                                }
                            },
                            {
                                "box": {
                                    "id": "print",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 218.0, 553.0, 90.0, 22.0 ],
                                    "text": "print SHRED"
                                }
                            },
                            {
                                "box": {
                                    "id": "cord-c",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 218.0, 479.0, 603.0, 33.0 ],
                                    "text": "The cord from chuck~'s rightmost outlet back into ck_code carries 'shred add|remove|dump'. Without it ck_code cannot replace or remove: it never learns the ids."
                                }
                            },
                            {
                                "box": {
                                    "id": "name-c",
                                    "linecount": 4,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 319.0, 519.0, 502.0, 60.0 ],
                                    "text": "Shreds are named after @shredname, else the @file name, else untitled-<n>.ck. \n\nThe [print SHRED] shows 'add <id> <name>' as each shred starts. Compile errors appear in the Max window."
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
                                    "destination": [ "ed", 0 ],
                                    "midpoints": [ 175.5, 504.0, 175.7578125, 504.0, 175.7578125, 578.13671875, 12.0, 578.13671875, 12.0, 147.0, 34.5, 147.0 ],
                                    "order": 1,
                                    "source": [ "ck", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "route", 0 ],
                                    "midpoints": [ 175.5, 516.0, 227.5, 516.0 ],
                                    "order": 0,
                                    "source": [ "ck", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ck", 0 ],
                                    "source": [ "ed", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "midpoints": [ 34.5, 129.0, 34.5, 129.0 ],
                                    "source": [ "m-add", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "midpoints": [ 79.5, 139.5859375, 36.0, 139.5859375, 36.0, 147.0, 34.5, 147.0 ],
                                    "source": [ "m-rep", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "midpoints": [ 144.5, 139.91796875, 36.0, 139.91796875, 36.0, 147.0, 34.5, 147.0 ],
                                    "source": [ "m-rm", 0 ]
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
                    "patching_rect": [ 20.0, 20.0, 100.0, 22.0 ],
                    "text": "p basic"
                }
            },
            {
                "box": {
                    "id": "tab-shared",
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
                        "rect": [ 0.0, 26.0, 959.0, 651.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "id": "desc",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 15.0, 714.0, 47.0 ],
                                    "text": "Boxes with the same name share shreds, like one file in two windows. Both editors below have @shredname drone.ck: add from one, then replace from the other with Cmd-\\. Ownership follows the name, so a replace from either takes over the latest drone.ck shred."
                                }
                            },
                            {
                                "box": {
                                    "ck_code_caret": 0,
                                    "ck_code_scroll": 0.0,
                                    "ck_code_text": "// edit the frequency, then cmd-\\ to replace the running shred\nTriOsc t => LPF f => dac;\n110 => t.freq;\n600 => f.freq;\n0.15 => t.gain;\n1::week => now;\n",
                                    "file": "",
                                    "id": "ed1",
                                    "maxclass": "ck_code",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 75.0, 420.0, 220.0 ],
                                    "shredname": "drone.ck"
                                }
                            },
                            {
                                "box": {
                                    "ck_code_caret": 0,
                                    "ck_code_scroll": 0.0,
                                    "ck_code_text": "// edit the frequency, then cmd-\\ to replace the running shred\nTriOsc t => LPF f => dac;\n165 => t.freq;\n600 => f.freq;\n0.15 => t.gain;\n1::week => now;\n",
                                    "file": "",
                                    "id": "ed2",
                                    "maxclass": "ck_code",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 460.0, 75.0, 420.0, 220.0 ],
                                    "shredname": "drone.ck"
                                }
                            },
                            {
                                "box": {
                                    "id": "ck",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 3,
                                    "outlettype": [ "signal", "signal", "" ],
                                    "patching_rect": [ 20.0, 330.0, 160.0, 22.0 ],
                                    "text": "chuck~ 2",
                                    "varname": "chuck-5"
                                }
                            },
                            {
                                "box": {
                                    "id": "dac",
                                    "maxclass": "ezdac~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 370.0, 45.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontface": 0,
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "mon",
                                    "maxclass": "ck_shreds",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 460.0, 330.0, 420.0, 180.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "mon-c",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 460.0, 515.0, 420.0, 20.0 ],
                                    "text": "ck_shreds lists every shred in chuck~; see its own help file."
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
                                    "destination": [ "ed1", 0 ],
                                    "order": 2,
                                    "source": [ "ck", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed2", 0 ],
                                    "order": 1,
                                    "source": [ "ck", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mon", 0 ],
                                    "order": 0,
                                    "source": [ "ck", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ck", 0 ],
                                    "source": [ "ed1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ck", 0 ],
                                    "source": [ "ed2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ck", 0 ],
                                    "source": [ "mon", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 130.0, 20.0, 100.0, 22.0 ],
                    "text": "p shared"
                }
            },
            {
                "box": {
                    "id": "tab-attributes",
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
                        "rect": [ 0.0, 26.0, 959.0, 651.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "id": "desc",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 15.0, 860.0, 33.0 ],
                                    "text": "Attributes are set from the inspector or with messages. Colors follow @theme unless set one by one (@bgcolor, @keywordcolor, ...). 'themes' prints the theme names."
                                }
                            },
                            {
                                "box": {
                                    "id": "am0",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 60.0, 110.0, 22.0 ],
                                    "text": "themes"
                                }
                            },
                            {
                                "box": {
                                    "id": "am1",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 140.0, 60.0, 110.0, 22.0 ],
                                    "text": "theme dracula"
                                }
                            },
                            {
                                "box": {
                                    "id": "am2",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 90.0, 110.0, 22.0 ],
                                    "text": "theme onedark"
                                }
                            },
                            {
                                "box": {
                                    "id": "am3",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 140.0, 90.0, 110.0, 22.0 ],
                                    "text": "fontsize 15"
                                }
                            },
                            {
                                "box": {
                                    "id": "am4",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 120.0, 110.0, 22.0 ],
                                    "text": "fontsize 12"
                                }
                            },
                            {
                                "box": {
                                    "id": "am5",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 140.0, 120.0, 110.0, 22.0 ],
                                    "text": "linenumbers 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "am6",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 150.0, 110.0, 22.0 ],
                                    "text": "linenumbers 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "am7",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 140.0, 150.0, 110.0, 22.0 ],
                                    "text": "wrap 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "am8",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 180.0, 110.0, 22.0 ],
                                    "text": "wrap 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "am9",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 140.0, 180.0, 110.0, 22.0 ],
                                    "text": "readonly 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "am10",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 210.0, 110.0, 22.0 ],
                                    "text": "readonly 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "am11",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 140.0, 210.0, 113.0, 22.0 ],
                                    "text": "shredname mine.ck"
                                }
                            },
                            {
                                "box": {
                                    "ck_code_caret": 0,
                                    "ck_code_scroll": 0.0,
                                    "ck_code_text": "// a box for trying attributes\nSinOsc s => dac;\n1::second => now;\n",
                                    "file": "",
                                    "id": "ed",
                                    "maxclass": "ck_code",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 270.0, 60.0, 610.0, 240.0 ],
                                    "shredname": ""
                                }
                            },
                            {
                                "box": {
                                    "id": "list",
                                    "linecount": 13,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 320.0, 466.0, 181.0 ],
                                    "text": "@file  path of a .ck file; read on load when @autoload is on\n@autoload (1)  read @file when it is set\n@autowrite (0)  write @file 400 ms after each edit\n@shredname  name for this box's shreds; default: the @file name, else untitled-<n>.ck\n@theme  onedark catppuccin dracula nord gruvbox monokai solarized\n@fontsize (12)  @tabwidth (4)  @scrollspeed (3)\n@linenumbers (1)  @titlebar (1)  @wrap (1)  @matchbrackets (1)\n@blink (1)  @blinkduration (500)  flash the code that was sent, in ms\n@completion (1)  Tab completes words, keywords and UGen names\n@autoclose (1)  type the closing bracket or quote\n@readonly (0)  no edits; sending still works\nThe text is saved in the patcher."
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "source": [ "am0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "source": [ "am1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "source": [ "am10", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "source": [ "am11", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "source": [ "am2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "source": [ "am3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "source": [ "am4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "source": [ "am5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "source": [ "am6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "source": [ "am7", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "source": [ "am8", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ed", 0 ],
                                    "source": [ "am9", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 240.0, 20.0, 100.0, 22.0 ],
                    "text": "p attributes"
                }
            }
        ],
        "lines": [],
        "autosave": 0
    }
}