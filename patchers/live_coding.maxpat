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
        "rect": [
            100.0,
            100.0,
            960.0,
            570.0
        ],
        "boxes": [
            {
                "box": {
                    "id": "title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        25.0,
                        12.0,
                        600.0,
                        24.0
                    ],
                    "text": "chuck~ : live-coding ChucK in Max",
                    "fontsize": 16.0,
                    "fontface": 1
                }
            },
            {
                "box": {
                    "id": "ed1",
                    "maxclass": "ck_code",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        25.0,
                        60.0,
                        500.0,
                        350.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "shredname": "arp.ck",
                    "ck_code_text": "// cmd-shift-return: add as a new shred\n// cmd-\\: replace it after an edit\nSawOsc s => LPF f => ADSR e => NRev r => dac;\ne.set(5::ms, 90::ms, 0.2, 120::ms);\n0.12 => s.gain;\n0.08 => r.mix;\n4 => f.Q;\n\n[48, 55, 60, 63, 67, 70, 72, 75] @=> int notes[];\n\nwhile (true) {\n    notes[Math.random2(0, notes.size() - 1)] => int n;\n    Std.mtof(n) => s.freq;\n    Math.random2f(500, 2500) => f.freq;\n    e.keyOn();\n    100::ms => now;\n    e.keyOff();\n    50::ms => now;\n}\n"
                }
            },
            {
                "box": {
                    "id": "ed2",
                    "maxclass": "ck_code",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        550.0,
                        60.0,
                        380.0,
                        165.0
                    ],
                    "outlettype": [
                        ""
                    ],
                    "shredname": "drone.ck",
                    "ck_code_text": "TriOsc a => LPF f => dac;\nTriOsc b => f;\n0.1 => a.gain => b.gain;\nStd.mtof(36) => a.freq;\nStd.mtof(43) * 1.003 => b.freq;\n400 => f.freq;\n1::week => now;\n"
                }
            },
            {
                "box": {
                    "id": "mon",
                    "maxclass": "ck_shreds",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        550.0,
                        245.0,
                        380.0,
                        165.0
                    ],
                    "outlettype": [
                        ""
                    ]
                }
            },
            {
                "box": {
                    "id": "ck",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 3,
                    "patching_rect": [
                        25.0,
                        450.0,
                        160.0,
                        22.0
                    ],
                    "outlettype": [
                        "signal",
                        "signal",
                        ""
                    ],
                    "text": "chuck~ 2"
                }
            },
            {
                "box": {
                    "id": "dac",
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [
                        25.0,
                        505.0,
                        45.0,
                        45.0
                    ]
                }
            },
            {
                "box": {
                    "id": "note",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        80.0,
                        517.0,
                        850.0,
                        20.0
                    ],
                    "text": "Turn on audio, click into an editor and press Cmd-Shift-Return (Ctrl-Shift-Return on Windows)."
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "source": [
                        "ck",
                        0
                    ],
                    "destination": [
                        "dac",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "ck",
                        1
                    ],
                    "destination": [
                        "dac",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "ed1",
                        0
                    ],
                    "destination": [
                        "ck",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "ed2",
                        0
                    ],
                    "destination": [
                        "ck",
                        0
                    ],
                    "midpoints": [
                        559.5,
                        231.0,
                        537.5,
                        231.0,
                        537.5,
                        430.0,
                        34.5,
                        430.0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "mon",
                        0
                    ],
                    "destination": [
                        "ck",
                        0
                    ],
                    "midpoints": [
                        559.5,
                        430.0,
                        34.5,
                        430.0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "ck",
                        2
                    ],
                    "destination": [
                        "ed1",
                        0
                    ],
                    "midpoints": [
                        175.5,
                        490.0,
                        12.0,
                        490.0,
                        12.0,
                        50.0,
                        34.5,
                        50.0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "ck",
                        2
                    ],
                    "destination": [
                        "ed2",
                        0
                    ],
                    "midpoints": [
                        175.5,
                        490.0,
                        945.0,
                        490.0,
                        945.0,
                        50.0,
                        559.5,
                        50.0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "ck",
                        2
                    ],
                    "destination": [
                        "mon",
                        0
                    ],
                    "midpoints": [
                        175.5,
                        490.0,
                        945.0,
                        490.0,
                        945.0,
                        239.0,
                        559.5,
                        239.0
                    ]
                }
            }
        ]
    }
}
