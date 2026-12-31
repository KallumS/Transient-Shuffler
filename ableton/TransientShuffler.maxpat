{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 0,
   "revision": 0,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   100.0,
   100.0,
   960.0,
   560.0
  ],
  "openinpresentation": 1,
  "default_fontsize": 10.0,
  "default_fontface": 0,
  "default_fontname": "Arial",
  "gridonopen": 1,
  "gridsize": [
   8.0,
   8.0
  ],
  "gridsnaponopen": 1,
  "objectsnaponopen": 1,
  "statusbarvisible": 2,
  "toolbarvisible": 1,
  "boxes": [
   {
    "box": {
     "id": "obj-1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20.0,
      20.0,
      50.0,
      22.0
     ],
     "outlettype": [
      "int"
     ],
     "text": "midiin"
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      120.0,
      20.0,
      90.0,
      22.0
     ],
     "outlettype": [
      "bang",
      "int",
      "int"
     ],
     "text": "live.thisdevice"
    }
   },
   {
    "box": {
     "id": "obj-3",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 5,
     "patching_rect": [
      20.0,
      200.0,
      140.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      "",
      "",
      ""
     ],
     "text": "p window",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       80.0,
       80.0,
       820.0,
       704.0
      ],
      "openinpresentation": 1,
      "toolbarvisible": 0,
      "statusbarvisible": 0,
      "enablehscroll": 0,
      "enablevscroll": 0,
      "title": "Transient Shuffler",
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          20.0,
          20.0,
          30.0,
          30.0
         ],
         "outlettype": [
          ""
         ],
         "text": "inlet",
         "comment": "window"
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          120.0,
          20.0,
          30.0,
          30.0
         ],
         "outlettype": [
          ""
         ],
         "text": "inlet",
         "comment": "MIDI, bang, restore, actions"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "v8ui",
         "numinlets": 1,
         "numoutlets": 5,
         "patching_rect": [
          120.0,
          80.0,
          820.0,
          704.0
         ],
         "outlettype": [
          "",
          "",
          "",
          "",
          ""
         ],
         "filename": "TransientShuffler.js",
         "parameter_enable": 0,
         "border": 0,
         "presentation": 1,
         "presentation_rect": [
          0.0,
          0.0,
          820.0,
          704.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120.0,
          824.0,
          30.0,
          30.0
         ],
         "text": "outlet"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          240.0,
          824.0,
          30.0,
          30.0
         ],
         "text": "outlet"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          360.0,
          824.0,
          30.0,
          30.0
         ],
         "text": "outlet"
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          480.0,
          824.0,
          30.0,
          30.0
         ],
         "text": "outlet"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          600.0,
          824.0,
          30.0,
          30.0
         ],
         "text": "outlet"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 4,
         "patching_rect": [
          320.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          "int",
          "int",
          "int",
          "int"
         ],
         "text": "key"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          320.0,
          50.0,
          75.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "prepend key"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-9",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-10",
          0
         ],
         "destination": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          1
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          2
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          3
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          4
         ],
         "destination": [
          "obj-8",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      420.0,
      55.0,
      22.0
     ],
     "text": "midiout"
    }
   },
   {
    "box": {
     "id": "obj-5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      200.0,
      420.0,
      80.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "pattr state",
     "parameter_enable": 1,
     "varname": "state",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "state",
       "parameter_shortname": "state",
       "parameter_type": 3,
       "parameter_invisible": 1,
       "parameter_initial_enable": 0
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-6",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      200.0,
      460.0,
      95.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend restore"
    }
   },
   {
    "box": {
     "id": "obj-7",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      420.0,
      420.0,
      244.0,
      40.0
     ],
     "text": "Show Window opens Transient Shuffler's own window.",
     "presentation": 1,
     "presentation_rect": [
      8.0,
      8.0,
      244.0,
      40.0
     ],
     "linecount": 2,
     "textcolor": [
      0.867,
      0.882,
      0.906,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "id": "obj-8",
     "maxclass": "live.text",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      420.0,
      20.0,
      120.0,
      20.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "Show Window",
     "texton": "Show Window",
     "mode": 0,
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      8.0,
      56.0,
      118.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-9",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      420.0,
      60.0,
      80.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "route bang 1"
    }
   },
   {
    "box": {
     "id": "obj-10",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      420.0,
      100.0,
      30.0,
      22.0
     ],
     "outlettype": [
      "bang"
     ],
     "text": "t b"
    }
   },
   {
    "box": {
     "id": "obj-11",
     "maxclass": "message",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      420.0,
      140.0,
      40.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "open"
    }
   },
   {
    "box": {
     "id": "obj-12",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      420.0,
      180.0,
      60.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "pcontrol"
    }
   },
   {
    "box": {
     "id": "obj-13",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      20.0,
      300.0,
      160.0,
      22.0
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       100.0,
       100.0,
       700.0,
       600.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          20.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 1"
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          140.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 2"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "codebox",
         "numinlets": 2,
         "numoutlets": 2,
         "patching_rect": [
          20.0,
          80.0,
          600.0,
          400.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "code": "// Transient Shuffler - translated by ableton/kit/jsfx2gen.js. Do not edit; rebuild.\nData V(410);\nBuffer M;\nParam w_ui_trig_src(0);\nParam w_ui_trig_part(0);\nParam w_ui_trig(0);\nParam w_ui_stop(0);\nBuffer mq;\nParam slider1(30, min=2, max=250);\nParam slider2(10, min=0.5, max=100);\nParam slider3(0, min=(-24), max=24);\nParam slider4(1, min=0, max=1);\nParam slider5(1, min=0, max=1);\nParam slider6((-30), min=(-60), max=(-6));\nParam slider7(0, min=0, max=1);\nParam slider8(0, min=0, max=2);\nParam slider9(0, min=(-24), max=12);\nParam slider10(1, min=0, max=1);\nParam slider11(1, min=0, max=1);\nParam slider12(0, min=0, max=1);\nParam slider13(0, min=0, max=19);\nParam slider14(0, min=0, max=1);\nParam slider15(100, min=0, max=100);\nParam slider16(0, min=(-10), max=10);\nParam slider17(0, min=0, max=1);\nParam tempo(120, min=1, max=999);\nParam play_state(0, min=0, max=8);\nParam beat_position(0);\nParam ts_num(4, min=1, max=64);\nParam ts_denom(4, min=1, max=64);\n\neel_mod(a, b) { ib = trunc(abs(b)); return ib >= 1 ? trunc(abs(a)) - ib * floor(trunc(abs(a)) / ib) : 0; }\neel_bor(a, b) { return bitor(trunc(a), trunc(b)); }\neel_band(a, b) { return bitand(trunc(a), trunc(b)); }\neel_bxor(a, b) { return bitxor(trunc(a), trunc(b)); }\neel_shl(a, b) { return trunc(a) * pow(2, trunc(b)); }\neel_shr(a, b) { return floor(trunc(a) / pow(2, trunc(b))); }\n\nf_shape_changed(V, M, mq) {\n  r = 0;\n  r = (((abs((((abs((((abs((((abs((((abs((((abs((((abs((((abs((((abs((((abs((abs(peek(V, 0) - peek(V, 164)) < 0.00001 ? 0 : 1)) >= 0.00001) || (abs((abs(peek(V, 1) - peek(V, 165)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 2) - peek(V, 166)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 3) - peek(V, 167)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 4) - peek(V, 168)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 5) - peek(V, 169)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 10) - peek(V, 170)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 11) - peek(V, 171)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 14) - peek(V, 172)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 15) - peek(V, 173)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 16) - peek(V, 174)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0);\n  return r;\n}\n\nf_clamp(V, M, mq, p0, p1, p2) {\n  r = 0;\n  r = max(p1, min(p2, p0));\n  return r;\n}\n\nf_read_frames(V, M, mq, p0, p1, p2, p3, p4) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0;\n  r = 0;\n  t1 = floor((peek(V, 92) / p1));\n  poke(V, t1, 193);\n  poke(V, 0, 194);\n  t2 = 0;\n  r = 0;\n  while (t2 < 1048576) {\n    if (!(abs((peek(V, 194) < p4 ? 1 : 0)) >= 0.00001)) {\n      break;\n    }\n    t3 = min(peek(V, 193), (p4 - peek(V, 194)));\n    poke(V, t3, 195);\n    t4 = peek(V, 104);\n    poke(V, t4, 196);\n    poke(V, 0, 197);\n    if ((abs((abs(p1 - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      t5 = min(1048576, trunc(peek(V, 195)));\n      for (t6 = 0; t6 < t5; t6 += 1) {\n        t7 = trunc(p2 + (peek(V, 194) + peek(V, 197)) + 0.00001);\n        t8 = trunc(p3 + (peek(V, 194) + peek(V, 197)) + 0.00001);\n        t9 = peek(M, trunc(peek(V, 196) + peek(V, 197) + 0.00001));\n        poke(M, t9, t8);\n        poke(M, t9, t7);\n        t10 = (peek(V, 197) + 1);\n        poke(V, t10, 197);\n      }\n    }\n    else {\n      if ((abs((abs(p1 - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        t11 = min(1048576, trunc(peek(V, 195)));\n        for (t12 = 0; t12 < t11; t12 += 1) {\n          t13 = trunc(p2 + (peek(V, 194) + peek(V, 197)) + 0.00001);\n          t14 = peek(M, trunc(peek(V, 196) + 0.00001));\n          poke(M, t14, t13);\n          t15 = trunc(p3 + (peek(V, 194) + peek(V, 197)) + 0.00001);\n          t16 = peek(M, trunc(peek(V, 196) + 1 + 0.00001));\n          poke(M, t16, t15);\n          t17 = (peek(V, 196) + 2);\n          poke(V, t17, 196);\n          t18 = (peek(V, 197) + 1);\n          poke(V, t18, 197);\n        }\n      }\n      else {\n        t19 = min(1048576, trunc(peek(V, 195)));\n        for (t20 = 0; t20 < t19; t20 += 1) {\n          poke(V, 0, 198);\n          poke(V, 0, 199);\n          poke(V, 0, 200);\n          t21 = min(1048576, trunc(p1));\n          for (t22 = 0; t22 < t21; t22 += 1) {\n            if ((abs(eel_band(peek(V, 200), 1)) >= 0.00001)) {\n              t23 = peek(M, trunc(peek(V, 196) + peek(V, 200) + 0.00001));\n              t24 = (peek(V, 198) + t23);\n              poke(V, t24, 198);\n            }\n            else {\n              t25 = peek(M, trunc(peek(V, 196) + peek(V, 200) + 0.00001));\n              t26 = (peek(V, 199) + t25);\n              poke(V, t26, 199);\n            }\n            t27 = (peek(V, 200) + 1);\n            poke(V, t27, 200);\n          }\n          t28 = trunc(p2 + (peek(V, 194) + peek(V, 197)) + 0.00001);\n          t29 = (peek(V, 199) / ceil((p1 / 2)));\n          poke(M, t29, t28);\n          t30 = trunc(p3 + (peek(V, 194) + peek(V, 197)) + 0.00001);\n          t31 = (peek(V, 198) / floor((p1 / 2)));\n          poke(M, t31, t30);\n          t32 = p1;\n          t33 = (peek(V, 196) + t32);\n          poke(V, t33, 196);\n          t34 = (peek(V, 197) + 1);\n          poke(V, t34, 197);\n        }\n      }\n    }\n    t35 = peek(V, 195);\n    t36 = (peek(V, 194) + t35);\n    poke(V, t36, 194);\n    r = t36;\n    t2 += 1;\n  }\n  return r;\n}\n\nf_lowpass(V, M, mq, p0, p1, p2, p3) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0;\n  r = 0;\n  t1 = (((2 * 3.141592653589793) * p2) / p3);\n  poke(V, t1, 208);\n  t2 = cos(peek(V, 208));\n  poke(V, t2, 209);\n  t3 = (sin(peek(V, 208)) / (2 * 0.70710678));\n  poke(V, t3, 210);\n  t4 = (1 + peek(V, 210));\n  poke(V, t4, 211);\n  t5 = (((1 - peek(V, 209)) * 0.5) / peek(V, 211));\n  poke(V, t5, 212);\n  t6 = ((1 - peek(V, 209)) / peek(V, 211));\n  poke(V, t6, 213);\n  t7 = peek(V, 212);\n  poke(V, t7, 214);\n  t8 = (((-2) * peek(V, 209)) / peek(V, 211));\n  poke(V, t8, 215);\n  t9 = ((1 - peek(V, 210)) / peek(V, 211));\n  poke(V, t9, 216);\n  poke(V, 0, 217);\n  poke(V, 0, 218);\n  poke(V, 0, 219);\n  poke(V, 0, 220);\n  poke(V, 0, 221);\n  t10 = min(1048576, trunc(p1));\n  for (t11 = 0; t11 < t10; t11 += 1) {\n    t12 = peek(M, trunc(p0 + peek(V, 221) + 0.00001));\n    poke(V, t12, 222);\n    t13 = (((((peek(V, 212) * peek(V, 222)) + (peek(V, 213) * peek(V, 220))) + (peek(V, 214) * peek(V, 219))) - (peek(V, 215) * peek(V, 218))) - (peek(V, 216) * peek(V, 217)));\n    poke(V, t13, 223);\n    t14 = peek(V, 220);\n    poke(V, t14, 219);\n    t15 = peek(V, 222);\n    poke(V, t15, 220);\n    t16 = peek(V, 218);\n    poke(V, t16, 217);\n    t17 = peek(V, 223);\n    poke(V, t17, 218);\n    t18 = trunc(p0 + peek(V, 221) + 0.00001);\n    t19 = peek(V, 223);\n    poke(M, t19, t18);\n    t20 = (peek(V, 221) + 1);\n    poke(V, t20, 221);\n  }\n  poke(V, 0, 217);\n  poke(V, 0, 218);\n  poke(V, 0, 219);\n  poke(V, 0, 220);\n  t21 = (p1 - 1);\n  poke(V, t21, 221);\n  t22 = min(1048576, trunc(p1));\n  r = 0;\n  for (t23 = 0; t23 < t22; t23 += 1) {\n    t24 = peek(M, trunc(p0 + peek(V, 221) + 0.00001));\n    poke(V, t24, 222);\n    t25 = (((((peek(V, 212) * peek(V, 222)) + (peek(V, 213) * peek(V, 220))) + (peek(V, 214) * peek(V, 219))) - (peek(V, 215) * peek(V, 218))) - (peek(V, 216) * peek(V, 217)));\n    poke(V, t25, 223);\n    t26 = peek(V, 220);\n    poke(V, t26, 219);\n    t27 = peek(V, 222);\n    poke(V, t27, 220);\n    t28 = peek(V, 218);\n    poke(V, t28, 217);\n    t29 = peek(V, 223);\n    poke(V, t29, 218);\n    t30 = trunc(p0 + peek(V, 221) + 0.00001);\n    t31 = peek(V, 223);\n    poke(M, t31, t30);\n    t32 = (peek(V, 221) - 1);\n    poke(V, t32, 221);\n    r = t32;\n  }\n  return r;\n}\n\nf_herm(V, M, mq, p0, p1, p2, p3) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0;\n  r = 0;\n  t1 = ((abs((p1 > 0 ? 1 : 0)) >= 0.00001) ? peek(M, trunc(p0 + (p1 - 1) + 0.00001)) : 0);\n  poke(V, t1, 227);\n  t2 = ((abs((p1 < p3 ? 1 : 0)) >= 0.00001) ? peek(M, trunc(p0 + p1 + 0.00001)) : 0);\n  poke(V, t2, 228);\n  t3 = ((abs(((p1 + 1) < p3 ? 1 : 0)) >= 0.00001) ? peek(M, trunc(p0 + (p1 + 1) + 0.00001)) : 0);\n  poke(V, t3, 229);\n  t4 = ((abs(((p1 + 2) < p3 ? 1 : 0)) >= 0.00001) ? peek(M, trunc(p0 + (p1 + 2) + 0.00001)) : 0);\n  poke(V, t4, 230);\n  t5 = (0.5 * (peek(V, 229) - peek(V, 227)));\n  poke(V, t5, 231);\n  t6 = (((peek(V, 227) - (2.5 * peek(V, 228))) + (2 * peek(V, 229))) - (0.5 * peek(V, 230)));\n  poke(V, t6, 232);\n  t7 = ((0.5 * (peek(V, 230) - peek(V, 227))) + (1.5 * (peek(V, 228) - peek(V, 229))));\n  poke(V, t7, 233);\n  r = ((((((peek(V, 233) * p2) + peek(V, 232)) * p2) + peek(V, 231)) * p2) + peek(V, 228));\n  return r;\n}\n\nf_load_into(V, M, mq, p0, p1, p2, p3) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0; t49 = 0; t50 = 0; t51 = 0; t52 = 0; t53 = 0; t54 = 0;\n  r = 0;\n  poke(V, 0, 187);\n  t1 = trunc(peek(V, 128) + p3 + 0.00001);\n  poke(M, 0, t1);\n  poke(V, 0, 188);\n  if ((abs((peek(V, 188) >= 0 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0, 189);\n    poke(V, 0, 190);\n    if ((abs((((abs((peek(V, 189) >= 1 ? 1 : 0)) >= 0.00001) && (abs((peek(V, 190) > 0 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t2 = floor((0 / peek(V, 189)));\n      poke(V, t2, 191);\n      t3 = (peek(V, 190) / peek(V, 83));\n      poke(V, t3, 192);\n      if ((abs((abs((peek(V, 192) - 1)) < 0.000001 ? 1 : 0)) >= 0.00001)) {\n        t4 = trunc(peek(V, 128) + p3 + 0.00001);\n        t5 = (peek(V, 191) > peek(V, 91) ? 1 : 0);\n        poke(M, t5, t4);\n        t6 = f_clamp(V, M, mq, peek(V, 191), 0, peek(V, 91));\n        poke(V, t6, 187);\n        t7 = f_read_frames(V, M, mq, peek(V, 188), peek(V, 189), p1, p2, peek(V, 187));\n      }\n      else {\n        if ((abs((peek(V, 191) > 0 ? 1 : 0)) >= 0.00001)) {\n          t8 = (floor(((peek(V, 191) - 1) / peek(V, 192))) + 1);\n          poke(V, t8, 187);\n          t9 = trunc(peek(V, 128) + p3 + 0.00001);\n          t10 = (peek(V, 187) > peek(V, 91) ? 1 : 0);\n          poke(M, t10, t9);\n          t11 = min(peek(V, 187), peek(V, 91));\n          poke(V, t11, 187);\n          t12 = peek(V, 103);\n          poke(V, t12, 201);\n          t13 = (peek(V, 103) + peek(V, 91));\n          poke(V, t13, 202);\n          poke(V, 0, 203);\n          poke(V, 0, 204);\n          poke(V, 0, 205);\n          t14 = 0;\n          while (t14 < 1048576) {\n            if (!(abs((peek(V, 203) < peek(V, 187) ? 1 : 0)) >= 0.00001)) {\n              break;\n            }\n            t15 = min((peek(V, 91) - peek(V, 204)), ((peek(V, 191) - peek(V, 205)) - peek(V, 204)));\n            poke(V, t15, 206);\n            t16 = f_read_frames(V, M, mq, peek(V, 188), peek(V, 189), (peek(V, 201) + peek(V, 204)), (peek(V, 202) + peek(V, 204)), peek(V, 206));\n            t17 = peek(V, 206);\n            t18 = (peek(V, 204) + t17);\n            poke(V, t18, 204);\n            t19 = ((peek(V, 205) + peek(V, 204)) >= peek(V, 191) ? 1 : 0);\n            poke(V, t19, 207);\n            if ((abs(((abs(peek(V, 207)) >= 0.00001) ? 0 : 1)) >= 0.00001)) {\n              t20 = peek(V, 133);\n              t21 = ((peek(V, 201) + peek(V, 204)) - (2 * peek(V, 132)));\n              t22 = min(trunc((2 * peek(V, 132))), 8388608);\n              if (t20 <= t21) {\n                for (t23 = 0; t23 < t22; t23 += 1) {\n                  poke(M, peek(M, trunc(t21 + t23 + 0.00001)), trunc(t20 + t23 + 0.00001));\n                }\n              }\n              else {\n                for (t23 = t22 - 1; t23 >= 0; t23 -= 1) {\n                  poke(M, peek(M, trunc(t21 + t23 + 0.00001)), trunc(t20 + t23 + 0.00001));\n                }\n              }\n              t24 = (peek(V, 133) + (2 * peek(V, 132)));\n              t25 = ((peek(V, 202) + peek(V, 204)) - (2 * peek(V, 132)));\n              t26 = min(trunc((2 * peek(V, 132))), 8388608);\n              if (t24 <= t25) {\n                for (t27 = 0; t27 < t26; t27 += 1) {\n                  poke(M, peek(M, trunc(t25 + t27 + 0.00001)), trunc(t24 + t27 + 0.00001));\n                }\n              }\n              else {\n                for (t27 = t26 - 1; t27 >= 0; t27 -= 1) {\n                  poke(M, peek(M, trunc(t25 + t27 + 0.00001)), trunc(t24 + t27 + 0.00001));\n                }\n              }\n            }\n            if ((abs((peek(V, 192) > 1.0001 ? 1 : 0)) >= 0.00001)) {\n              t28 = f_lowpass(V, M, mq, peek(V, 201), peek(V, 204), (0.45 * peek(V, 83)), peek(V, 190));\n              t29 = f_lowpass(V, M, mq, peek(V, 202), peek(V, 204), (0.45 * peek(V, 83)), peek(V, 190));\n            }\n            t30 = ((abs(peek(V, 207)) >= 0.00001) ? peek(V, 187) : min(peek(V, 187), floor((((peek(V, 205) + peek(V, 204)) - peek(V, 132)) / peek(V, 192)))));\n            poke(V, t30, 224);\n            t31 = min(1048576, trunc((peek(V, 224) - peek(V, 203))));\n            for (t32 = 0; t32 < t31; t32 += 1) {\n              t33 = ((peek(V, 203) * peek(V, 192)) - peek(V, 205));\n              poke(V, t33, 225);\n              t34 = floor(peek(V, 225));\n              poke(V, t34, 226);\n              t35 = trunc(p1 + peek(V, 203) + 0.00001);\n              t36 = f_herm(V, M, mq, peek(V, 201), peek(V, 226), (peek(V, 225) - peek(V, 226)), peek(V, 204));\n              poke(M, t36, t35);\n              t37 = trunc(p2 + peek(V, 203) + 0.00001);\n              t38 = f_herm(V, M, mq, peek(V, 202), peek(V, 226), (peek(V, 225) - peek(V, 226)), peek(V, 204));\n              poke(M, t38, t37);\n              t39 = (peek(V, 203) + 1);\n              poke(V, t39, 203);\n            }\n            if ((abs(((abs(peek(V, 207)) >= 0.00001) ? 0 : 1)) >= 0.00001)) {\n              t40 = peek(V, 201);\n              t41 = peek(V, 133);\n              t42 = min(trunc((2 * peek(V, 132))), 8388608);\n              if (t40 <= t41) {\n                for (t43 = 0; t43 < t42; t43 += 1) {\n                  poke(M, peek(M, trunc(t41 + t43 + 0.00001)), trunc(t40 + t43 + 0.00001));\n                }\n              }\n              else {\n                for (t43 = t42 - 1; t43 >= 0; t43 -= 1) {\n                  poke(M, peek(M, trunc(t41 + t43 + 0.00001)), trunc(t40 + t43 + 0.00001));\n                }\n              }\n              t44 = peek(V, 202);\n              t45 = (peek(V, 133) + (2 * peek(V, 132)));\n              t46 = min(trunc((2 * peek(V, 132))), 8388608);\n              if (t44 <= t45) {\n                for (t47 = 0; t47 < t46; t47 += 1) {\n                  poke(M, peek(M, trunc(t45 + t47 + 0.00001)), trunc(t44 + t47 + 0.00001));\n                }\n              }\n              else {\n                for (t47 = t46 - 1; t47 >= 0; t47 -= 1) {\n                  poke(M, peek(M, trunc(t45 + t47 + 0.00001)), trunc(t44 + t47 + 0.00001));\n                }\n              }\n              t48 = (peek(V, 204) - (2 * peek(V, 132)));\n              t49 = (peek(V, 205) + t48);\n              poke(V, t49, 205);\n              t50 = (2 * peek(V, 132));\n              poke(V, t50, 204);\n            }\n            t14 += 1;\n          }\n        }\n      }\n      t51 = trunc(peek(V, 117) + p3 + 0.00001);\n      t52 = peek(V, 190);\n      poke(M, t52, t51);\n      t53 = trunc(peek(V, 118) + p3 + 0.00001);\n      t54 = peek(V, 189);\n      poke(M, t54, t53);\n    }\n  }\n  r = peek(V, 187);\n  return r;\n}\n\nf_base_name(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0;\n  r = 0;\n  t1 = (0 - 1);\n  poke(V, t1, 235);\n  t2 = 0;\n  while (t2 < 1048576) {\n    t3 = (abs((peek(V, 235) >= 0 ? 1 : 0)) >= 0.00001) ? 1 : 0;\n    if (t3 != 0) {\n      poke(V, 0, 236);\n      t3 = (abs((abs(0 - 47) < 0.00001 ? 0 : 1)) >= 0.00001) ? 1 : 0;\n    }\n    if (!(abs((((abs(t3) >= 0.00001) && (abs((abs(peek(V, 236) - 92) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      break;\n    }\n    t4 = (peek(V, 235) - 1);\n    poke(V, t4, 235);\n    t2 += 1;\n  }\n  r = 0;\n  return r;\n}\n\nf_load_slot(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0;\n  r = 0;\n  if ((abs((abs(p0 - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    if ((abs(0) >= 0.00001)) {\n      t2 = f_load_into(V, M, mq, 0, peek(V, 95), peek(V, 96), 0);\n      t1 = t2;\n    }\n    else {\n      t1 = 0;\n    }\n    poke(V, t1, 234);\n    t3 = f_base_name(V, M, mq, 0, 0);\n    t4 = trunc(peek(V, 119) + 0.00001);\n    t5 = (((abs(0) >= 0.00001) && (abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0);\n    poke(M, t5, t4);\n  }\n  else {\n    if ((abs(0) >= 0.00001)) {\n      t7 = f_load_into(V, M, mq, 0, peek(V, 97), peek(V, 98), 1);\n      t6 = t7;\n    }\n    else {\n      t6 = 0;\n    }\n    poke(V, t6, 234);\n    t8 = f_base_name(V, M, mq, 0, 0);\n    t9 = trunc(peek(V, 119) + 1 + 0.00001);\n    t10 = (((abs(0) >= 0.00001) && (abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0);\n    poke(M, t10, t9);\n  }\n  t11 = trunc(peek(V, 114) + p0 + 0.00001);\n  t12 = peek(V, 234);\n  poke(M, t12, t11);\n  if ((abs(peek(M, trunc(peek(V, 119) + p0 + 0.00001))) >= 0.00001)) {\n    poke(V, 1, 237);\n  }\n  t13 = peek(V, 83);\n  poke(V, t13, 185);\n  poke(V, 1, 238);\n  poke(V, 1, 175);\n  r = 1;\n  return r;\n}\n\nf_calc_splice(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0;\n  r = 0;\n  t1 = max(1, floor(((peek(V, 0) * 0.001) * peek(V, 83))));\n  poke(V, t1, 239);\n  t2 = max(1, floor(((peek(V, 1) * 0.001) * peek(V, 83))));\n  poke(V, t2, 240);\n  t3 = peek(V, 239);\n  poke(V, t3, 241);\n  r = t3;\n  return r;\n}\n\nf_db2g(V, M, mq, p0) {\n  r = 0;\n  r = pow(10, (p0 / 20));\n  return r;\n}\n\nf_find_onset(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0;\n  r = 0;\n  t1 = peek(M, trunc(peek(V, 112) + p0 + 0.00001));\n  poke(V, t1, 242);\n  t2 = peek(M, trunc(peek(V, 113) + p0 + 0.00001));\n  poke(V, t2, 243);\n  t3 = peek(M, trunc(peek(V, 114) + p0 + 0.00001));\n  poke(V, t3, 244);\n  poke(V, 0, 245);\n  poke(V, 0, 246);\n  t4 = min(1048576, trunc(peek(V, 244)));\n  for (t5 = 0; t5 < t4; t5 += 1) {\n    t6 = max(abs(peek(M, trunc(peek(V, 242) + peek(V, 246) + 0.00001))), abs(peek(M, trunc(peek(V, 243) + peek(V, 246) + 0.00001))));\n    poke(V, t6, 247);\n    if ((abs((peek(V, 247) > peek(V, 245) ? 1 : 0)) >= 0.00001)) {\n      t7 = peek(V, 247);\n      poke(V, t7, 245);\n    }\n    t8 = (peek(V, 246) + 1);\n    poke(V, t8, 246);\n  }\n  t9 = trunc(peek(V, 116) + p0 + 0.00001);\n  t10 = peek(V, 245);\n  poke(M, t10, t9);\n  t11 = peek(V, 245);\n  t12 = f_db2g(V, M, mq, peek(V, 5));\n  t13 = (t11 * t12);\n  poke(V, t13, 248);\n  poke(V, 0, 246);\n  t14 = 0;\n  while (t14 < 1048576) {\n    if (!(abs((((abs((peek(V, 246) < peek(V, 244) ? 1 : 0)) >= 0.00001) && (abs((max(abs(peek(M, trunc(peek(V, 242) + peek(V, 246) + 0.00001))), abs(peek(M, trunc(peek(V, 243) + peek(V, 246) + 0.00001)))) < peek(V, 248) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      break;\n    }\n    t15 = (peek(V, 246) + 1);\n    poke(V, t15, 246);\n    t14 += 1;\n  }\n  t16 = trunc(peek(V, 115) + p0 + 0.00001);\n  t17 = ((abs((peek(V, 246) < peek(V, 244) ? 1 : 0)) >= 0.00001) ? peek(V, 246) : 0);\n  poke(M, t17, t16);\n  r = t17;\n  return r;\n}\n\nf_find_attack_end(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0; t49 = 0; t50 = 0; t51 = 0; t52 = 0; t53 = 0; t54 = 0; t55 = 0; t56 = 0; t57 = 0; t58 = 0; t59 = 0; t60 = 0; t61 = 0; t62 = 0; t63 = 0; t64 = 0; t65 = 0; t66 = 0; t67 = 0; t68 = 0; t69 = 0; t70 = 0; t71 = 0; t72 = 0; t73 = 0; t74 = 0; t75 = 0; t76 = 0;\n  r = 0;\n  t1 = peek(M, trunc(peek(V, 112) + p0 + 0.00001));\n  poke(V, t1, 249);\n  t2 = peek(M, trunc(peek(V, 113) + p0 + 0.00001));\n  poke(V, t2, 250);\n  t3 = peek(M, trunc(peek(V, 114) + p0 + 0.00001));\n  poke(V, t3, 251);\n  t4 = peek(M, trunc(peek(V, 115) + p0 + 0.00001));\n  poke(V, t4, 252);\n  t5 = max(1, floor((0.001 * peek(V, 83))));\n  poke(V, t5, 253);\n  t6 = max(0, min(floor(((peek(V, 251) - peek(V, 252)) / peek(V, 253))), 300));\n  poke(V, t6, 254);\n  t7 = peek(V, 131);\n  poke(V, t7, 255);\n  t8 = (peek(V, 131) + 300);\n  poke(V, t8, 256);\n  t9 = (peek(V, 131) + 600);\n  poke(V, t9, 257);\n  t10 = (((2 * 3.141592653589793) * 2500) / peek(V, 83));\n  poke(V, t10, 258);\n  t11 = cos(peek(V, 258));\n  poke(V, t11, 259);\n  t12 = (sin(peek(V, 258)) / (2 * 0.70710678));\n  poke(V, t12, 260);\n  t13 = (1 + peek(V, 260));\n  poke(V, t13, 261);\n  t14 = (((1 + peek(V, 259)) * 0.5) / peek(V, 261));\n  poke(V, t14, 262);\n  t15 = ((-(1 + peek(V, 259))) / peek(V, 261));\n  poke(V, t15, 263);\n  t16 = peek(V, 262);\n  poke(V, t16, 264);\n  t17 = (((-2) * peek(V, 259)) / peek(V, 261));\n  poke(V, t17, 265);\n  t18 = ((1 - peek(V, 260)) / peek(V, 261));\n  poke(V, t18, 266);\n  poke(V, 0, 267);\n  poke(V, 0, 268);\n  poke(V, 0, 269);\n  poke(V, 0, 270);\n  t19 = max(0, (peek(V, 252) - (5 * peek(V, 253))));\n  poke(V, t19, 271);\n  t20 = min(1048576, trunc((peek(V, 252) - peek(V, 271))));\n  for (t21 = 0; t21 < t20; t21 += 1) {\n    t22 = ((peek(M, trunc(peek(V, 249) + peek(V, 271) + 0.00001)) + peek(M, trunc(peek(V, 250) + peek(V, 271) + 0.00001))) * 0.5);\n    poke(V, t22, 272);\n    t23 = (((((peek(V, 262) * peek(V, 272)) + (peek(V, 263) * peek(V, 270))) + (peek(V, 264) * peek(V, 269))) - (peek(V, 265) * peek(V, 268))) - (peek(V, 266) * peek(V, 267)));\n    poke(V, t23, 273);\n    t24 = peek(V, 270);\n    poke(V, t24, 269);\n    t25 = peek(V, 272);\n    poke(V, t25, 270);\n    t26 = peek(V, 268);\n    poke(V, t26, 267);\n    t27 = peek(V, 273);\n    poke(V, t27, 268);\n    t28 = (peek(V, 271) + 1);\n    poke(V, t28, 271);\n  }\n  poke(V, 0, 274);\n  t29 = min(1048576, trunc(peek(V, 254)));\n  for (t30 = 0; t30 < t29; t30 += 1) {\n    t31 = trunc(peek(V, 255) + peek(V, 274) + 0.00001);\n    t32 = trunc(peek(V, 256) + peek(V, 274) + 0.00001);\n    poke(M, 0, t32);\n    poke(M, 0, t31);\n    t33 = min(1048576, trunc(peek(V, 253)));\n    for (t34 = 0; t34 < t33; t34 += 1) {\n      t35 = ((peek(M, trunc(peek(V, 249) + peek(V, 271) + 0.00001)) + peek(M, trunc(peek(V, 250) + peek(V, 271) + 0.00001))) * 0.5);\n      poke(V, t35, 272);\n      t36 = (((((peek(V, 262) * peek(V, 272)) + (peek(V, 263) * peek(V, 270))) + (peek(V, 264) * peek(V, 269))) - (peek(V, 265) * peek(V, 268))) - (peek(V, 266) * peek(V, 267)));\n      poke(V, t36, 273);\n      t37 = peek(V, 270);\n      poke(V, t37, 269);\n      t38 = peek(V, 272);\n      poke(V, t38, 270);\n      t39 = peek(V, 268);\n      poke(V, t39, 267);\n      t40 = peek(V, 273);\n      poke(V, t40, 268);\n      t41 = trunc(peek(V, 255) + peek(V, 274) + 0.00001);\n      t42 = max(peek(M, trunc(peek(V, 255) + peek(V, 274) + 0.00001)), max(abs(peek(M, trunc(peek(V, 249) + peek(V, 271) + 0.00001))), abs(peek(M, trunc(peek(V, 250) + peek(V, 271) + 0.00001)))));\n      poke(M, t42, t41);\n      t43 = trunc(peek(V, 256) + peek(V, 274) + 0.00001);\n      t44 = max(peek(M, trunc(peek(V, 256) + peek(V, 274) + 0.00001)), abs(peek(V, 273)));\n      poke(M, t44, t43);\n      t45 = (peek(V, 271) + 1);\n      poke(V, t45, 271);\n    }\n    t46 = (peek(V, 274) + 1);\n    poke(V, t46, 274);\n  }\n  poke(V, 6, 275);\n  t47 = (1 - exp(((-1) / 2)));\n  poke(V, t47, 276);\n  t48 = (1 - exp(((-1) / 20)));\n  poke(V, t48, 277);\n  poke(V, 0, 278);\n  poke(V, 0, 279);\n  poke(V, 0, 280);\n  poke(V, 0, 281);\n  poke(V, 0, 274);\n  t49 = 0;\n  while (t49 < 1048576) {\n    if (!(abs((((abs((peek(V, 274) < peek(V, 254) ? 1 : 0)) >= 0.00001) && (abs(((abs(peek(V, 281)) >= 0.00001) ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      break;\n    }\n    poke(V, 0, 282);\n    t50 = max(0, (peek(V, 274) - peek(V, 275)));\n    poke(V, t50, 283);\n    t51 = min(1048576, trunc((min(peek(V, 254), ((peek(V, 274) + peek(V, 275)) + 1)) - peek(V, 283))));\n    for (t52 = 0; t52 < t51; t52 += 1) {\n      t53 = max(peek(V, 282), peek(M, trunc(peek(V, 255) + peek(V, 283) + 0.00001)));\n      poke(V, t53, 282);\n      t54 = (peek(V, 283) + 1);\n      poke(V, t54, 283);\n    }\n    t55 = (peek(V, 276) * (peek(V, 282) - peek(V, 279)));\n    t56 = (peek(V, 279) + t55);\n    poke(V, t56, 279);\n    t57 = (peek(V, 277) * (peek(V, 282) - peek(V, 278)));\n    t58 = (peek(V, 278) + t57);\n    poke(V, t58, 278);\n    if ((abs(((abs(peek(V, 280)) >= 0.00001) ? 0 : 1)) >= 0.00001)) {\n      if ((abs((peek(V, 279) > (peek(V, 278) * 1.1) ? 1 : 0)) >= 0.00001)) {\n        poke(V, 1, 280);\n      }\n    }\n    else {\n      if ((abs((peek(V, 279) < peek(V, 278) ? 1 : 0)) >= 0.00001)) {\n        t59 = max(1, (peek(V, 274) - peek(V, 275)));\n        poke(V, t59, 281);\n      }\n    }\n    t60 = (peek(V, 274) + 1);\n    poke(V, t60, 274);\n    t49 += 1;\n  }\n  poke(V, 0, 284);\n  poke(V, 0, 285);\n  poke(V, 0, 274);\n  t61 = min(1048576, trunc(peek(V, 254)));\n  for (t62 = 0; t62 < t61; t62 += 1) {\n    t63 = trunc(peek(V, 257) + peek(V, 274) + 0.00001);\n    t64 = max(peek(M, trunc(peek(V, 256) + max(0, (peek(V, 274) - 1)) + 0.00001)), max(peek(M, trunc(peek(V, 256) + peek(V, 274) + 0.00001)), peek(M, trunc(peek(V, 256) + min((peek(V, 254) - 1), (peek(V, 274) + 1)) + 0.00001))));\n    poke(M, t64, t63);\n    if ((abs((peek(M, trunc(peek(V, 257) + peek(V, 274) + 0.00001)) > peek(V, 284) ? 1 : 0)) >= 0.00001)) {\n      t65 = peek(M, trunc(peek(V, 257) + peek(V, 274) + 0.00001));\n      poke(V, t65, 284);\n      t66 = peek(V, 274);\n      poke(V, t66, 285);\n    }\n    t67 = (peek(V, 274) + 1);\n    poke(V, t67, 274);\n  }\n  poke(V, 0, 286);\n  if ((abs((peek(V, 284) > (peek(M, trunc(peek(V, 116) + p0 + 0.00001)) * 0.01) ? 1 : 0)) >= 0.00001)) {\n    t68 = (peek(V, 284) * 0.1);\n    poke(V, t68, 287);\n    t69 = peek(V, 285);\n    poke(V, t69, 274);\n    t70 = 0;\n    while (t70 < 1048576) {\n      if (!(abs((((abs((peek(V, 274) < peek(V, 254) ? 1 : 0)) >= 0.00001) && (abs(((abs(peek(V, 286)) >= 0.00001) ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n        break;\n      }\n      if ((abs((peek(M, trunc(peek(V, 257) + peek(V, 274) + 0.00001)) < peek(V, 287) ? 1 : 0)) >= 0.00001)) {\n        t71 = max(1, peek(V, 274));\n        poke(V, t71, 286);\n      }\n      t72 = (peek(V, 274) + 1);\n      poke(V, t72, 274);\n      t70 += 1;\n    }\n  }\n  t73 = ((abs((((abs(peek(V, 281)) >= 0.00001) && (abs(peek(V, 286)) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? min(peek(V, 281), peek(V, 286)) : max(peek(V, 281), peek(V, 286)));\n  poke(V, t73, 274);\n  t74 = trunc(peek(V, 123) + p0 + 0.00001);\n  if ((abs((peek(V, 274) > 0 ? 1 : 0)) >= 0.00001)) {\n    t76 = f_clamp(V, M, mq, (peek(V, 274) * peek(V, 253)), floor((0.002 * peek(V, 83))), floor((0.25 * peek(V, 83))));\n    t75 = t76;\n  }\n  else {\n    t75 = 0;\n  }\n  poke(M, t75, t74);\n  r = t75;\n  return r;\n}\n\nf_alike(V, M, mq, p0, p1, p2, p3, p4, p5, p6, p7, p8) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0;\n  r = 0;\n  poke(V, 0, 306);\n  poke(V, 0, 307);\n  poke(V, 0, 308);\n  t1 = min(1048576, trunc(p8));\n  for (t2 = 0; t2 < t1; t2 += 1) {\n    if ((abs((p3 < p2 ? 1 : 0)) >= 0.00001)) {\n      t3 = peek(M, trunc(p0 + p3 + 0.00001));\n      poke(V, t3, 309);\n      t4 = peek(M, trunc(p1 + p3 + 0.00001));\n      poke(V, t4, 310);\n    }\n    else {\n      poke(V, 0, 310);\n      poke(V, 0, 309);\n    }\n    if ((abs((((abs((p7 >= 0 ? 1 : 0)) >= 0.00001) && (abs((p7 < p6 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t5 = peek(M, trunc(p4 + p7 + 0.00001));\n      poke(V, t5, 311);\n      t6 = peek(M, trunc(p5 + p7 + 0.00001));\n      poke(V, t6, 312);\n    }\n    else {\n      poke(V, 0, 312);\n      poke(V, 0, 311);\n    }\n    t7 = ((peek(V, 309) * peek(V, 311)) + (peek(V, 310) * peek(V, 312)));\n    t8 = (peek(V, 308) + t7);\n    poke(V, t8, 308);\n    t9 = ((peek(V, 309) * peek(V, 309)) + (peek(V, 310) * peek(V, 310)));\n    t10 = (peek(V, 307) + t9);\n    poke(V, t10, 307);\n    t11 = ((peek(V, 311) * peek(V, 311)) + (peek(V, 312) * peek(V, 312)));\n    t12 = (peek(V, 306) + t11);\n    poke(V, t12, 306);\n    t13 = (p3 + 1);\n    p3 = t13;\n    t14 = (p7 + 1);\n    p7 = t14;\n  }\n  t15 = peek(V, 307);\n  poke(V, t15, 313);\n  t16 = peek(V, 306);\n  poke(V, t16, 314);\n  if ((abs(((peek(V, 307) * peek(V, 306)) > 0 ? 1 : 0)) >= 0.00001)) {\n    r = (peek(V, 308) / sqrt(abs((peek(V, 307) * peek(V, 306)))));\n  }\n  else {\n    r = 0;\n  }\n  return r;\n}\n\nf_best_lag(V, M, mq, p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0;\n  r = 0;\n  t1 = (peek(V, 134) + (2 * p8));\n  poke(V, t1, 317);\n  t2 = peek(V, 134);\n  poke(V, t2, 318);\n  t3 = p3;\n  poke(V, t3, 319);\n  poke(V, 0, 320);\n  t4 = min(1048576, trunc(p8));\n  for (t5 = 0; t5 < t4; t5 += 1) {\n    if ((abs((peek(V, 319) < p2 ? 1 : 0)) >= 0.00001)) {\n      t6 = trunc(peek(V, 318) + 0.00001);\n      t7 = peek(M, trunc(p0 + peek(V, 319) + 0.00001));\n      poke(M, t7, t6);\n      t8 = trunc(peek(V, 318) + 1 + 0.00001);\n      t9 = peek(M, trunc(p1 + peek(V, 319) + 0.00001));\n      poke(M, t9, t8);\n    }\n    else {\n      t10 = trunc(peek(V, 318) + 0.00001);\n      t11 = trunc(peek(V, 318) + 1 + 0.00001);\n      poke(M, 0, t11);\n      poke(M, 0, t10);\n    }\n    t12 = ((peek(M, trunc(peek(V, 318) + 0.00001)) * peek(M, trunc(peek(V, 318) + 0.00001))) + (peek(M, trunc(peek(V, 318) + 1 + 0.00001)) * peek(M, trunc(peek(V, 318) + 1 + 0.00001))));\n    t13 = (peek(V, 320) + t12);\n    poke(V, t13, 320);\n    t14 = (peek(V, 318) + 2);\n    poke(V, t14, 318);\n    t15 = (peek(V, 319) + 1);\n    poke(V, t15, 319);\n  }\n  t16 = peek(V, 317);\n  poke(V, t16, 318);\n  t17 = (p7 - p9);\n  poke(V, t17, 319);\n  t18 = min(1048576, trunc((p8 + (2 * p9))));\n  for (t19 = 0; t19 < t18; t19 += 1) {\n    if ((abs((((abs((peek(V, 319) >= 0 ? 1 : 0)) >= 0.00001) && (abs((peek(V, 319) < p6 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t20 = trunc(peek(V, 318) + 0.00001);\n      t21 = peek(M, trunc(p4 + peek(V, 319) + 0.00001));\n      poke(M, t21, t20);\n      t22 = trunc(peek(V, 318) + 1 + 0.00001);\n      t23 = peek(M, trunc(p5 + peek(V, 319) + 0.00001));\n      poke(M, t23, t22);\n    }\n    else {\n      t24 = trunc(peek(V, 318) + 0.00001);\n      t25 = trunc(peek(V, 318) + 1 + 0.00001);\n      poke(M, 0, t25);\n      poke(M, 0, t24);\n    }\n    t26 = (peek(V, 318) + 2);\n    poke(V, t26, 318);\n    t27 = (peek(V, 319) + 1);\n    poke(V, t27, 319);\n  }\n  poke(V, 0, 321);\n  poke(V, 0, 322);\n  t28 = (-p9);\n  poke(V, t28, 323);\n  if ((abs((peek(V, 320) > (((2 * p8) * p10) * p10) ? 1 : 0)) >= 0.00001)) {\n    t29 = min(1048576, trunc(((2 * p9) + 1)));\n    for (t30 = 0; t30 < t29; t30 += 1) {\n      poke(V, 0, 324);\n      poke(V, 0, 325);\n      t31 = peek(V, 134);\n      poke(V, t31, 326);\n      t32 = (peek(V, 317) + (2 * (peek(V, 323) + p9)));\n      poke(V, t32, 327);\n      t33 = min(1048576, trunc(p8));\n      for (t34 = 0; t34 < t33; t34 += 1) {\n        t35 = peek(M, trunc(peek(V, 327) + 0.00001));\n        poke(V, t35, 328);\n        t36 = peek(M, trunc(peek(V, 327) + 1 + 0.00001));\n        poke(V, t36, 329);\n        t37 = ((peek(M, trunc(peek(V, 326) + 0.00001)) * peek(V, 328)) + (peek(M, trunc(peek(V, 326) + 1 + 0.00001)) * peek(V, 329)));\n        t38 = (peek(V, 325) + t37);\n        poke(V, t38, 325);\n        t39 = ((peek(V, 328) * peek(V, 328)) + (peek(V, 329) * peek(V, 329)));\n        t40 = (peek(V, 324) + t39);\n        poke(V, t40, 324);\n        t41 = (peek(V, 326) + 2);\n        poke(V, t41, 326);\n        t42 = (peek(V, 327) + 2);\n        poke(V, t42, 327);\n      }\n      if ((abs((peek(V, 324) > (((2 * p8) * p11) * p11) ? 1 : 0)) >= 0.00001)) {\n        t43 = (peek(V, 325) / sqrt(abs((peek(V, 320) * peek(V, 324)))));\n        poke(V, t43, 330);\n        if ((abs((abs(peek(V, 330)) > abs(peek(V, 321)) ? 1 : 0)) >= 0.00001)) {\n          t44 = peek(V, 330);\n          poke(V, t44, 321);\n          t45 = peek(V, 323);\n          poke(V, t45, 322);\n        }\n      }\n      t46 = (peek(V, 323) + 1);\n      poke(V, t46, 323);\n    }\n  }\n  r = peek(V, 322);\n  return r;\n}\n\nf_region_peak(V, M, mq, p0, p1, p2, p3, p4) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0;\n  r = 0;\n  poke(V, 0, 346);\n  t1 = max(p3, 0);\n  poke(V, t1, 347);\n  t2 = min(p4, p2);\n  p4 = t2;\n  t3 = 0;\n  while (t3 < 1048576) {\n    if (!(abs((peek(V, 347) < p4 ? 1 : 0)) >= 0.00001)) {\n      break;\n    }\n    t4 = max(abs(peek(M, trunc(p0 + peek(V, 347) + 0.00001))), abs(peek(M, trunc(p1 + peek(V, 347) + 0.00001))));\n    poke(V, t4, 348);\n    if ((abs((peek(V, 348) > peek(V, 346) ? 1 : 0)) >= 0.00001)) {\n      t5 = peek(V, 348);\n      poke(V, t5, 346);\n    }\n    t6 = (peek(V, 347) + 1);\n    poke(V, t6, 347);\n    t3 += 1;\n  }\n  r = peek(V, 346);\n  return r;\n}\n\nf_attack_peak(V, M, mq, p0, p1, p2, p3, p4, p5, p6, p7) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0;\n  r = 0;\n  t1 = f_region_peak(V, M, mq, p0, p1, p2, (p3 - p4), (p3 + p5));\n  poke(V, t1, 349);\n  poke(V, 0, 350);\n  t2 = min(1048576, trunc(max(0, min(p6, ((p2 - p3) - p5)))));\n  for (t3 = 0; t3 < t2; t3 += 1) {\n    t4 = ((peek(V, 350) + 0.5) / p6);\n    poke(V, t4, 351);\n    t5 = cos(((peek(V, 351) * 3.141592653589793) * 0.5));\n    poke(V, t5, 352);\n    t6 = sin(((peek(V, 351) * 3.141592653589793) * 0.5));\n    poke(V, t6, 353);\n    t7 = max(peek(V, 349), ((max(abs(peek(M, trunc(p0 + ((p3 + p5) + peek(V, 350)) + 0.00001))), abs(peek(M, trunc(p1 + ((p3 + p5) + peek(V, 350)) + 0.00001)))) * peek(V, 352)) / sqrt(abs((1 + (((2 * p7) * peek(V, 352)) * peek(V, 353)))))));\n    poke(V, t7, 349);\n    t8 = (peek(V, 350) + 1);\n    poke(V, t8, 350);\n  }\n  r = peek(V, 349);\n  return r;\n}\n\nf_make_hybrid(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0; t49 = 0; t50 = 0; t51 = 0; t52 = 0; t53 = 0; t54 = 0; t55 = 0; t56 = 0; t57 = 0; t58 = 0; t59 = 0; t60 = 0; t61 = 0; t62 = 0; t63 = 0; t64 = 0; t65 = 0; t66 = 0; t67 = 0; t68 = 0; t69 = 0; t70 = 0; t71 = 0; t72 = 0; t73 = 0; t74 = 0; t75 = 0; t76 = 0; t77 = 0; t78 = 0; t79 = 0; t80 = 0; t81 = 0; t82 = 0; t83 = 0; t84 = 0; t85 = 0; t86 = 0; t87 = 0; t88 = 0; t89 = 0; t90 = 0; t91 = 0; t92 = 0; t93 = 0; t94 = 0; t95 = 0; t96 = 0; t97 = 0; t98 = 0; t99 = 0; t100 = 0; t101 = 0; t102 = 0; t103 = 0; t104 = 0; t105 = 0; t106 = 0; t107 = 0; t108 = 0; t109 = 0; t110 = 0; t111 = 0; t112 = 0; t113 = 0; t114 = 0; t115 = 0; t116 = 0; t117 = 0; t118 = 0; t119 = 0; t120 = 0; t121 = 0; t122 = 0; t123 = 0; t124 = 0; t125 = 0; t126 = 0; t127 = 0; t128 = 0; t129 = 0; t130 = 0; t131 = 0; t132 = 0; t133 = 0; t134 = 0; t135 = 0; t136 = 0; t137 = 0; t138 = 0; t139 = 0; t140 = 0; t141 = 0; t142 = 0; t143 = 0; t144 = 0; t145 = 0; t146 = 0; t147 = 0; t148 = 0; t149 = 0; t150 = 0; t151 = 0; t152 = 0; t153 = 0; t154 = 0; t155 = 0; t156 = 0; t157 = 0; t158 = 0; t159 = 0; t160 = 0; t161 = 0; t162 = 0; t163 = 0; t164 = 0; t165 = 0; t166 = 0; t167 = 0; t168 = 0; t169 = 0; t170 = 0; t171 = 0; t172 = 0; t173 = 0; t174 = 0; t175 = 0; t176 = 0; t177 = 0; t178 = 0; t179 = 0; t180 = 0;\n  r = 0;\n  t1 = peek(M, trunc(peek(V, 112) + p0 + 0.00001));\n  poke(V, t1, 288);\n  t2 = peek(M, trunc(peek(V, 113) + p0 + 0.00001));\n  poke(V, t2, 289);\n  t3 = peek(M, trunc(peek(V, 112) + p1 + 0.00001));\n  poke(V, t3, 290);\n  t4 = peek(M, trunc(peek(V, 113) + p1 + 0.00001));\n  poke(V, t4, 291);\n  t5 = peek(M, trunc(peek(V, 114) + p1 + 0.00001));\n  poke(V, t5, 292);\n  t6 = peek(M, trunc(peek(V, 115) + p1 + 0.00001));\n  poke(V, t6, 293);\n  t7 = peek(M, trunc(peek(V, 112) + p2 + 0.00001));\n  poke(V, t7, 294);\n  t8 = peek(M, trunc(peek(V, 113) + p2 + 0.00001));\n  poke(V, t8, 295);\n  t9 = peek(M, trunc(peek(V, 114) + p2 + 0.00001));\n  poke(V, t9, 296);\n  t10 = peek(M, trunc(peek(V, 115) + p2 + 0.00001));\n  poke(V, t10, 297);\n  t11 = ((abs((((abs(peek(V, 10)) >= 0.00001) && (abs((peek(M, trunc(peek(V, 123) + p1 + 0.00001)) > 0 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? peek(M, trunc(peek(V, 123) + p1 + 0.00001)) : peek(V, 239));\n  poke(V, t11, 298);\n  t12 = max(1, floor(((peek(V, 1) * 0.001) * peek(V, 83))));\n  poke(V, t12, 299);\n  t13 = (peek(V, 292) - peek(V, 293));\n  poke(V, t13, 300);\n  t14 = max(1, min(peek(V, 299), max((peek(V, 300) - peek(V, 298)), floor((peek(V, 300) / 4)))));\n  poke(V, t14, 299);\n  t15 = max(0, min(peek(V, 298), (peek(V, 300) - peek(V, 299))));\n  poke(V, t15, 298);\n  t16 = peek(V, 298);\n  poke(V, t16, 301);\n  t17 = floor((0.0025 * peek(V, 83)));\n  poke(V, t17, 302);\n  t18 = min(peek(V, 299), max(16, floor((0.01 * peek(V, 83)))));\n  poke(V, t18, 303);\n  poke(V, 0, 304);\n  poke(V, 1, 305);\n  t19 = f_alike(V, M, mq, peek(V, 290), peek(V, 291), peek(V, 292), (peek(V, 293) + peek(V, 301)), peek(V, 294), peek(V, 295), peek(V, 296), (peek(V, 297) + peek(V, 301)), peek(V, 303));\n  poke(V, t19, 315);\n  poke(V, t19, 316);\n  if ((abs(peek(V, 4)) >= 0.00001)) {\n    t20 = f_best_lag(V, M, mq, peek(V, 290), peek(V, 291), peek(V, 292), (peek(V, 293) + peek(V, 301)), peek(V, 294), peek(V, 295), peek(V, 296), (peek(V, 297) + peek(V, 301)), peek(V, 303), peek(V, 302), (0.001 * peek(M, trunc(peek(V, 116) + p1 + 0.00001))), (0.001 * peek(M, trunc(peek(V, 116) + p2 + 0.00001))));\n    poke(V, t20, 331);\n    if ((abs((abs(peek(V, 321)) >= 0.25 ? 1 : 0)) >= 0.00001)) {\n      if ((abs((abs(peek(V, 315)) < (abs(peek(V, 321)) - 0.001) ? 1 : 0)) >= 0.00001)) {\n        t21 = peek(V, 331);\n        poke(V, t21, 304);\n        t22 = peek(V, 321);\n        poke(V, t22, 316);\n      }\n      if ((abs((peek(V, 316) < 0 ? 1 : 0)) >= 0.00001)) {\n        poke(V, (-1), 305);\n      }\n    }\n  }\n  if ((abs((abs(peek(V, 15) - 0) < 0.00001 ? 0 : 1)) >= 0.00001)) {\n    t23 = floor((((peek(V, 15) * 0.001) * peek(V, 83)) + 0.5));\n    t24 = (peek(V, 304) + t23);\n    poke(V, t24, 304);\n    t25 = f_alike(V, M, mq, peek(V, 290), peek(V, 291), peek(V, 292), (peek(V, 293) + peek(V, 301)), peek(V, 294), peek(V, 295), peek(V, 296), ((peek(V, 297) + peek(V, 301)) + peek(V, 304)), peek(V, 303));\n    poke(V, t25, 316);\n  }\n  if ((abs(peek(V, 16)) >= 0.00001)) {\n    t26 = (-peek(V, 305));\n    poke(V, t26, 305);\n  }\n  t27 = floor((0.005 * peek(V, 83)));\n  poke(V, t27, 332);\n  t28 = min(peek(V, 293), peek(V, 332));\n  poke(V, t28, 333);\n  if ((abs((peek(V, 14) < 100 ? 1 : 0)) >= 0.00001)) {\n    t29 = max(peek(V, 333), (min(peek(V, 297), peek(V, 332)) + max(0, peek(V, 304))));\n    poke(V, t29, 333);\n  }\n  if ((abs(peek(V, 11)) >= 0.00001)) {\n    t30 = floor((0.005 * peek(V, 83)));\n    poke(V, t30, 332);\n    t31 = min((peek(V, 298) + peek(V, 332)), max(peek(V, 298), (peek(V, 300) - peek(V, 299))));\n    poke(V, t31, 334);\n    poke(V, 0, 335);\n    poke(V, 0, 336);\n    t32 = max(1, (peek(V, 298) - peek(V, 332)));\n    poke(V, t32, 337);\n    t33 = min(1048576, trunc(((peek(V, 334) + 1) - peek(V, 337))));\n    for (t34 = 0; t34 < t33; t34 += 1) {\n      t35 = (peek(V, 293) + peek(V, 337));\n      poke(V, t35, 338);\n      t36 = ((peek(V, 297) + peek(V, 337)) + peek(V, 304));\n      poke(V, t36, 339);\n      t37 = ((abs((peek(V, 338) < peek(V, 292) ? 1 : 0)) >= 0.00001) ? (abs(peek(M, trunc(peek(V, 290) + peek(V, 338) + 0.00001))) + abs(peek(M, trunc(peek(V, 291) + peek(V, 338) + 0.00001)))) : 0);\n      poke(V, t37, 340);\n      t38 = ((abs((((abs((peek(V, 339) >= 0 ? 1 : 0)) >= 0.00001) && (abs((peek(V, 339) < peek(V, 296) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? (abs(peek(M, trunc(peek(V, 294) + peek(V, 339) + 0.00001))) + abs(peek(M, trunc(peek(V, 295) + peek(V, 339) + 0.00001)))) : 0);\n      poke(V, t38, 341);\n      t39 = (peek(V, 340) * peek(V, 340));\n      t40 = (peek(V, 336) + t39);\n      poke(V, t40, 336);\n      t41 = (peek(V, 341) * peek(V, 341));\n      t42 = (peek(V, 335) + t41);\n      poke(V, t42, 335);\n      t43 = (peek(V, 337) + 1);\n      poke(V, t43, 337);\n    }\n    t44 = (sqrt(abs((peek(V, 336) / ((2 * peek(V, 332)) + 1)))) + 1e-9);\n    poke(V, t44, 336);\n    t45 = (sqrt(abs((peek(V, 335) / ((2 * peek(V, 332)) + 1)))) + 1e-9);\n    poke(V, t45, 335);\n    poke(V, 1000000000, 342);\n    t46 = peek(V, 298);\n    poke(V, t46, 343);\n    t47 = max(1, (peek(V, 298) - peek(V, 332)));\n    poke(V, t47, 337);\n    t48 = min(1048576, trunc(((peek(V, 334) + 1) - peek(V, 337))));\n    for (t49 = 0; t49 < t48; t49 += 1) {\n      t50 = (peek(V, 293) + peek(V, 337));\n      poke(V, t50, 338);\n      t51 = ((peek(V, 297) + peek(V, 337)) + peek(V, 304));\n      poke(V, t51, 339);\n      t52 = ((abs((peek(V, 338) < peek(V, 292) ? 1 : 0)) >= 0.00001) ? (abs(peek(M, trunc(peek(V, 290) + peek(V, 338) + 0.00001))) + abs(peek(M, trunc(peek(V, 291) + peek(V, 338) + 0.00001)))) : 0);\n      poke(V, t52, 340);\n      t53 = ((abs((((abs((peek(V, 339) >= 0 ? 1 : 0)) >= 0.00001) && (abs((peek(V, 339) < peek(V, 296) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? (abs(peek(M, trunc(peek(V, 294) + peek(V, 339) + 0.00001))) + abs(peek(M, trunc(peek(V, 295) + peek(V, 339) + 0.00001)))) : 0);\n      poke(V, t53, 341);\n      t54 = (((peek(V, 340) / peek(V, 336)) + (peek(V, 341) / peek(V, 335))) + ((0.5 * abs((peek(V, 337) - peek(V, 298)))) / peek(V, 332)));\n      poke(V, t54, 344);\n      if ((abs((peek(V, 344) < peek(V, 342) ? 1 : 0)) >= 0.00001)) {\n        t55 = peek(V, 344);\n        poke(V, t55, 342);\n        t56 = peek(V, 337);\n        poke(V, t56, 343);\n      }\n      t57 = (peek(V, 337) + 1);\n      poke(V, t57, 337);\n    }\n    t58 = peek(V, 343);\n    poke(V, t58, 298);\n    t59 = peek(V, 298);\n    poke(V, t59, 301);\n    t60 = f_alike(V, M, mq, peek(V, 290), peek(V, 291), peek(V, 292), (peek(V, 293) + peek(V, 301)), peek(V, 294), peek(V, 295), peek(V, 296), ((peek(V, 297) + peek(V, 301)) + peek(V, 304)), peek(V, 303));\n    poke(V, t60, 316);\n  }\n  t61 = max((peek(V, 305) * peek(V, 316)), 0);\n  poke(V, t61, 316);\n  t62 = f_db2g(V, M, mq, peek(V, 2));\n  poke(V, t62, 345);\n  if ((abs(peek(V, 3)) >= 0.00001)) {\n    t63 = f_attack_peak(V, M, mq, peek(V, 290), peek(V, 291), peek(V, 292), peek(V, 293), peek(V, 333), peek(V, 301), peek(V, 299), peek(V, 316));\n    poke(V, t63, 354);\n    t64 = f_attack_peak(V, M, mq, peek(V, 294), peek(V, 295), peek(V, 296), peek(V, 297), peek(V, 333), peek(V, 301), peek(V, 299), peek(V, 316));\n    poke(V, t64, 355);\n    if ((abs((((abs((peek(V, 354) > 0.000001 ? 1 : 0)) >= 0.00001) && (abs((peek(V, 355) > 0.000001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t65 = (peek(V, 355) / peek(V, 354));\n      t66 = f_db2g(V, M, mq, 24);\n      t67 = min(t65, t66);\n      t68 = (peek(V, 345) * t67);\n      poke(V, t68, 345);\n    }\n  }\n  poke(V, 1, 356);\n  poke(V, 0, 357);\n  t69 = peek(V, 316);\n  poke(V, t69, 358);\n  if ((abs((peek(V, 14) < 100 ? 1 : 0)) >= 0.00001)) {\n    t70 = f_clamp(V, M, mq, (peek(V, 14) * 0.01), 0, 1);\n    poke(V, t70, 359);\n    t71 = sin(((peek(V, 359) * 3.141592653589793) * 0.5));\n    poke(V, t71, 356);\n    t72 = cos(((peek(V, 359) * 3.141592653589793) * 0.5));\n    poke(V, t72, 357);\n    t73 = ((2 * peek(V, 356)) * peek(V, 357));\n    t74 = peek(V, 305);\n    t75 = f_alike(V, M, mq, peek(V, 290), peek(V, 291), peek(V, 292), peek(V, 293), peek(V, 294), peek(V, 295), peek(V, 296), (peek(V, 297) + peek(V, 304)), max(1, peek(V, 301)));\n    t76 = (1 / sqrt(abs((1 + (t73 * max(0, (t74 * t75)))))));\n    poke(V, t76, 360);\n    t77 = peek(V, 360);\n    t78 = (peek(V, 356) * t77);\n    poke(V, t78, 356);\n    t79 = peek(V, 360);\n    t80 = (peek(V, 357) * t79);\n    poke(V, t80, 357);\n    t81 = peek(V, 305);\n    t82 = f_alike(V, M, mq, peek(V, 290), peek(V, 291), peek(V, 292), (peek(V, 293) + peek(V, 301)), peek(V, 294), peek(V, 295), peek(V, 296), ((peek(V, 297) + peek(V, 301)) + peek(V, 304)), peek(V, 303));\n    t83 = (t81 * t82);\n    poke(V, t83, 361);\n    t84 = ((peek(V, 356) * peek(V, 345)) * sqrt(abs(peek(V, 313))));\n    poke(V, t84, 340);\n    t85 = (peek(V, 357) * sqrt(abs(peek(V, 314))));\n    poke(V, t85, 341);\n    t86 = (((peek(V, 340) * peek(V, 340)) + (peek(V, 341) * peek(V, 341))) + (((2 * peek(V, 361)) * peek(V, 340)) * peek(V, 341)));\n    poke(V, t86, 360);\n    if ((abs((peek(V, 360) > 0 ? 1 : 0)) >= 0.00001)) {\n      t88 = f_clamp(V, M, mq, (((peek(V, 361) * peek(V, 340)) + peek(V, 341)) / sqrt(abs(peek(V, 360)))), 0, 1);\n      t87 = t88;\n    }\n    else {\n      t87 = 0;\n    }\n    poke(V, t87, 358);\n  }\n  t89 = ((peek(V, 345) * peek(V, 305)) * peek(V, 356));\n  poke(V, t89, 362);\n  t90 = min((peek(V, 333) + max(((peek(V, 296) - peek(V, 297)) - peek(V, 304)), (peek(V, 301) + peek(V, 299)))), peek(V, 91));\n  poke(V, t90, 363);\n  poke(V, 0, 364);\n  poke(V, 0, 365);\n  t91 = min(1048576, trunc(min((peek(V, 333) + peek(V, 301)), peek(V, 363))));\n  for (t92 = 0; t92 < t91; t92 += 1) {\n    t93 = ((peek(V, 293) + peek(V, 365)) - peek(V, 333));\n    poke(V, t93, 338);\n    t94 = (((peek(V, 297) + peek(V, 365)) - peek(V, 333)) + peek(V, 304));\n    poke(V, t94, 339);\n    poke(V, 0, 366);\n    poke(V, 0, 367);\n    if ((abs((((abs((peek(V, 338) >= 0 ? 1 : 0)) >= 0.00001) && (abs((peek(V, 338) < peek(V, 292) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t95 = (peek(V, 362) * peek(M, trunc(peek(V, 290) + peek(V, 338) + 0.00001)));\n      poke(V, t95, 367);\n      t96 = (peek(V, 362) * peek(M, trunc(peek(V, 291) + peek(V, 338) + 0.00001)));\n      poke(V, t96, 366);\n    }\n    if ((abs((((abs((((abs((peek(V, 357) > 0 ? 1 : 0)) >= 0.00001) && (abs((peek(V, 339) >= 0 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs((peek(V, 339) < peek(V, 296) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t97 = (peek(V, 357) * peek(M, trunc(peek(V, 294) + peek(V, 339) + 0.00001)));\n      t98 = (peek(V, 367) + t97);\n      poke(V, t98, 367);\n      t99 = (peek(V, 357) * peek(M, trunc(peek(V, 295) + peek(V, 339) + 0.00001)));\n      t100 = (peek(V, 366) + t99);\n      poke(V, t100, 366);\n    }\n    t101 = trunc(peek(V, 288) + peek(V, 365) + 0.00001);\n    t102 = peek(V, 367);\n    poke(M, t102, t101);\n    t103 = trunc(peek(V, 289) + peek(V, 365) + 0.00001);\n    t104 = peek(V, 366);\n    poke(M, t104, t103);\n    t105 = max(peek(V, 364), max(abs(peek(V, 367)), abs(peek(V, 366))));\n    poke(V, t105, 364);\n    t106 = (peek(V, 365) + 1);\n    poke(V, t106, 365);\n  }\n  t107 = min(1048576, trunc(min(peek(V, 299), (peek(V, 363) - peek(V, 365)))));\n  for (t108 = 0; t108 < t107; t108 += 1) {\n    t109 = (peek(V, 365) - peek(V, 333));\n    poke(V, t109, 337);\n    t110 = (peek(V, 293) + peek(V, 337));\n    poke(V, t110, 338);\n    t111 = ((peek(V, 297) + peek(V, 337)) + peek(V, 304));\n    poke(V, t111, 339);\n    t112 = (((peek(V, 337) - peek(V, 301)) + 0.5) / peek(V, 299));\n    poke(V, t112, 359);\n    t113 = cos(((peek(V, 359) * 3.141592653589793) * 0.5));\n    poke(V, t113, 368);\n    t114 = sin(((peek(V, 359) * 3.141592653589793) * 0.5));\n    poke(V, t114, 369);\n    t115 = (1 / sqrt(abs((((peek(V, 368) * peek(V, 368)) + (peek(V, 369) * peek(V, 369))) + (((2 * peek(V, 358)) * peek(V, 368)) * peek(V, 369))))));\n    poke(V, t115, 360);\n    t116 = (peek(V, 338) < peek(V, 292) ? 1 : 0);\n    poke(V, t116, 370);\n    t117 = (((abs((peek(V, 339) >= 0 ? 1 : 0)) >= 0.00001) && (abs((peek(V, 339) < peek(V, 296) ? 1 : 0)) >= 0.00001)) ? 1 : 0);\n    poke(V, t117, 371);\n    t118 = ((peek(V, 360) * (peek(V, 369) + (peek(V, 368) * peek(V, 357)))) * peek(V, 371));\n    poke(V, t118, 369);\n    t119 = ((peek(V, 362) * peek(V, 360)) * peek(V, 370));\n    t120 = (peek(V, 368) * t119);\n    poke(V, t120, 368);\n    t121 = min(peek(V, 338), (peek(V, 292) - 1));\n    poke(V, t121, 338);\n    t122 = f_clamp(V, M, mq, peek(V, 339), 0, (peek(V, 296) - 1));\n    poke(V, t122, 339);\n    t123 = trunc(peek(V, 288) + peek(V, 365) + 0.00001);\n    t124 = ((peek(V, 368) * peek(M, trunc(peek(V, 290) + peek(V, 338) + 0.00001))) + (peek(V, 369) * peek(M, trunc(peek(V, 294) + peek(V, 339) + 0.00001))));\n    poke(M, t124, t123);\n    t125 = trunc(peek(V, 289) + peek(V, 365) + 0.00001);\n    t126 = ((peek(V, 368) * peek(M, trunc(peek(V, 291) + peek(V, 338) + 0.00001))) + (peek(V, 369) * peek(M, trunc(peek(V, 295) + peek(V, 339) + 0.00001))));\n    poke(M, t126, t125);\n    t127 = max(peek(V, 364), max(abs(peek(M, trunc(peek(V, 288) + peek(V, 365) + 0.00001))), abs(peek(M, trunc(peek(V, 289) + peek(V, 365) + 0.00001)))));\n    poke(V, t127, 364);\n    t128 = (peek(V, 365) + 1);\n    poke(V, t128, 365);\n  }\n  t129 = peek(V, 365);\n  poke(V, t129, 372);\n  t130 = ((peek(V, 297) + (peek(V, 372) - peek(V, 333))) + peek(V, 304));\n  poke(V, t130, 373);\n  if ((abs((peek(V, 373) < 0 ? 1 : 0)) >= 0.00001)) {\n    t131 = min((-peek(V, 373)), (peek(V, 363) - peek(V, 372)));\n    poke(V, t131, 374);\n    t132 = (peek(V, 288) + peek(V, 372));\n    t133 = min(trunc(peek(V, 374)), 8388608);\n    for (t134 = 0; t134 < t133; t134 += 1) {\n      poke(M, 0, trunc(t132 + t134 + 0.00001));\n    }\n    t135 = (peek(V, 289) + peek(V, 372));\n    t136 = min(trunc(peek(V, 374)), 8388608);\n    for (t137 = 0; t137 < t136; t137 += 1) {\n      poke(M, 0, trunc(t135 + t137 + 0.00001));\n    }\n    t138 = peek(V, 374);\n    t139 = (peek(V, 372) + t138);\n    poke(V, t139, 372);\n    t140 = peek(V, 374);\n    t141 = (peek(V, 373) + t140);\n    poke(V, t141, 373);\n  }\n  t142 = max(0, min((peek(V, 363) - peek(V, 372)), (peek(V, 296) - peek(V, 373))));\n  poke(V, t142, 374);\n  t143 = (peek(V, 288) + peek(V, 372));\n  t144 = (peek(V, 294) + peek(V, 373));\n  t145 = min(trunc(peek(V, 374)), 8388608);\n  if (t143 <= t144) {\n    for (t146 = 0; t146 < t145; t146 += 1) {\n      poke(M, peek(M, trunc(t144 + t146 + 0.00001)), trunc(t143 + t146 + 0.00001));\n    }\n  }\n  else {\n    for (t146 = t145 - 1; t146 >= 0; t146 -= 1) {\n      poke(M, peek(M, trunc(t144 + t146 + 0.00001)), trunc(t143 + t146 + 0.00001));\n    }\n  }\n  t147 = (peek(V, 289) + peek(V, 372));\n  t148 = (peek(V, 295) + peek(V, 373));\n  t149 = min(trunc(peek(V, 374)), 8388608);\n  if (t147 <= t148) {\n    for (t150 = 0; t150 < t149; t150 += 1) {\n      poke(M, peek(M, trunc(t148 + t150 + 0.00001)), trunc(t147 + t150 + 0.00001));\n    }\n  }\n  else {\n    for (t150 = t149 - 1; t150 >= 0; t150 -= 1) {\n      poke(M, peek(M, trunc(t148 + t150 + 0.00001)), trunc(t147 + t150 + 0.00001));\n    }\n  }\n  if ((abs(((peek(V, 372) + peek(V, 374)) < peek(V, 363) ? 1 : 0)) >= 0.00001)) {\n    t151 = ((peek(V, 288) + peek(V, 372)) + peek(V, 374));\n    t152 = min(trunc(((peek(V, 363) - peek(V, 372)) - peek(V, 374))), 8388608);\n    for (t153 = 0; t153 < t152; t153 += 1) {\n      poke(M, 0, trunc(t151 + t153 + 0.00001));\n    }\n    t154 = ((peek(V, 289) + peek(V, 372)) + peek(V, 374));\n    t155 = min(trunc(((peek(V, 363) - peek(V, 372)) - peek(V, 374))), 8388608);\n    for (t156 = 0; t156 < t155; t156 += 1) {\n      poke(M, 0, trunc(t154 + t156 + 0.00001));\n    }\n  }\n  t157 = trunc(peek(V, 115) + p0 + 0.00001);\n  t158 = peek(V, 333);\n  poke(M, t158, t157);\n  t159 = trunc(peek(V, 116) + p0 + 0.00001);\n  t160 = peek(V, 364);\n  t161 = f_region_peak(V, M, mq, peek(V, 294), peek(V, 295), peek(V, 296), (((peek(V, 297) + peek(V, 301)) + peek(V, 299)) + peek(V, 304)), peek(V, 296));\n  t162 = max(t160, t161);\n  poke(M, t162, t159);\n  t163 = trunc(peek(V, 120) + p0 + 0.00001);\n  t164 = peek(V, 304);\n  poke(M, t164, t163);\n  t165 = trunc(peek(V, 121) + p0 + 0.00001);\n  t166 = peek(V, 305);\n  poke(M, t166, t165);\n  t167 = trunc(peek(V, 122) + p0 + 0.00001);\n  t168 = peek(V, 345);\n  poke(M, t168, t167);\n  t169 = trunc(peek(V, 124) + p0 + 0.00001);\n  t170 = peek(V, 298);\n  poke(M, t170, t169);\n  t171 = trunc(peek(V, 125) + p0 + 0.00001);\n  t172 = peek(V, 299);\n  poke(M, t172, t171);\n  t173 = trunc(peek(V, 126) + p0 + 0.00001);\n  t174 = peek(V, 301);\n  poke(M, t174, t173);\n  t175 = trunc(peek(V, 127) + p0 + 0.00001);\n  t176 = peek(V, 316);\n  poke(M, t176, t175);\n  t177 = trunc(peek(V, 129) + p0 + 0.00001);\n  t178 = peek(V, 358);\n  poke(M, t178, t177);\n  t179 = trunc(peek(V, 114) + p0 + 0.00001);\n  t180 = peek(V, 363);\n  poke(M, t180, t179);\n  r = t180;\n  return r;\n}\n\nf_recompute(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0;\n  r = 0;\n  poke(V, 0, 175);\n  t1 = peek(V, 0);\n  poke(V, t1, 164);\n  t2 = peek(V, 1);\n  poke(V, t2, 165);\n  t3 = peek(V, 2);\n  poke(V, t3, 166);\n  t4 = peek(V, 3);\n  poke(V, t4, 167);\n  t5 = peek(V, 4);\n  poke(V, t5, 168);\n  t6 = peek(V, 10);\n  poke(V, t6, 170);\n  t7 = peek(V, 11);\n  poke(V, t7, 171);\n  t8 = peek(V, 14);\n  poke(V, t8, 172);\n  t9 = peek(V, 15);\n  poke(V, t9, 173);\n  t10 = peek(V, 16);\n  poke(V, t10, 174);\n  t11 = f_calc_splice(V, M, mq);\n  if ((abs((((abs(peek(V, 238)) >= 0.00001) || (abs((abs(peek(V, 5) - peek(V, 169)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    if ((abs((peek(M, trunc(peek(V, 114) + 0.00001)) > 0 ? 1 : 0)) >= 0.00001)) {\n      t12 = f_find_onset(V, M, mq, 0);\n      t13 = f_find_attack_end(V, M, mq, 0);\n    }\n    else {\n      t14 = trunc(peek(V, 115) + 0.00001);\n      t15 = trunc(peek(V, 116) + 0.00001);\n      t16 = trunc(peek(V, 123) + 0.00001);\n      poke(M, 0, t16);\n      poke(M, 0, t15);\n      poke(M, 0, t14);\n    }\n    if ((abs((peek(M, trunc(peek(V, 114) + 1 + 0.00001)) > 0 ? 1 : 0)) >= 0.00001)) {\n      t17 = f_find_onset(V, M, mq, 1);\n      t18 = f_find_attack_end(V, M, mq, 1);\n    }\n    else {\n      t19 = trunc(peek(V, 115) + 1 + 0.00001);\n      t20 = trunc(peek(V, 116) + 1 + 0.00001);\n      t21 = trunc(peek(V, 123) + 1 + 0.00001);\n      poke(M, 0, t21);\n      poke(M, 0, t20);\n      poke(M, 0, t19);\n    }\n    t22 = peek(V, 5);\n    poke(V, t22, 169);\n    poke(V, 0, 238);\n  }\n  if ((abs((((abs((peek(M, trunc(peek(V, 114) + 0.00001)) > 0 ? 1 : 0)) >= 0.00001) && (abs((peek(M, trunc(peek(V, 114) + 1 + 0.00001)) > 0 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    t23 = f_make_hybrid(V, M, mq, 2, 1, 0);\n    t24 = f_make_hybrid(V, M, mq, 3, 0, 1);\n  }\n  else {\n    t25 = trunc(peek(V, 114) + 2 + 0.00001);\n    t26 = trunc(peek(V, 114) + 3 + 0.00001);\n    poke(M, 0, t26);\n    poke(M, 0, t25);\n  }\n  t27 = (peek(V, 375) + 1);\n  poke(V, t27, 375);\n  r = t27;\n  return r;\n}\n\nf_housekeeping(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0;\n  r = 0;\n  t1 = (abs((abs(peek(V, 185) - peek(V, 83)) < 0.00001 ? 0 : 1)) >= 0.00001) ? 1 : 0;\n  if (t1 != 0) {\n    t2 = (abs(0) >= 0.00001) ? 1 : 0;\n    if (t2 == 0) {\n      t2 = (abs(0) >= 0.00001) ? 1 : 0;\n    }\n    t1 = (abs(t2) >= 0.00001) ? 1 : 0;\n  }\n  if ((abs(t1) >= 0.00001)) {\n    poke(V, 1, 186);\n  }\n  if ((abs(peek(V, 186)) >= 0.00001)) {\n    poke(V, 0, 186);\n    t3 = f_load_slot(V, M, mq, 0);\n    t4 = f_load_slot(V, M, mq, 1);\n  }\n  if ((abs(peek(V, 175)) >= 0.00001)) {\n    t5 = f_recompute(V, M, mq);\n    r = t5;\n  }\n  else {\n    r = 0;\n  }\n  return r;\n}\n\nf_start_voice(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0;\n  r = 0;\n  if ((abs((peek(M, trunc(peek(V, 114) + p0 + 0.00001)) > 0 ? 1 : 0)) >= 0.00001)) {\n    t1 = peek(V, 378);\n    poke(V, t1, 379);\n    t2 = eel_mod((peek(V, 378) + 1), peek(V, 94));\n    poke(V, t2, 378);\n    t3 = trunc(peek(V, 107) + peek(V, 379) + 0.00001);\n    t4 = p0;\n    poke(M, t4, t3);\n    t5 = trunc(peek(V, 108) + peek(V, 379) + 0.00001);\n    t6 = (-p2);\n    poke(M, t6, t5);\n    t7 = trunc(peek(V, 109) + peek(V, 379) + 0.00001);\n    t8 = p1;\n    poke(M, t8, t7);\n    t9 = trunc(peek(V, 111) + peek(V, 379) + 0.00001);\n    poke(M, 0, t9);\n    t10 = trunc(peek(V, 110) + peek(V, 379) + 0.00001);\n    poke(M, 1, t10);\n    t11 = peek(V, 379);\n    poke(V, t11, 377);\n    r = t11;\n  }\n  else {\n    r = 0;\n  }\n  return r;\n}\n\nf_start_part(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0;\n  r = 0;\n  t1 = peek(V, 110);\n  t2 = min(trunc(peek(V, 94)), 8388608);\n  for (t3 = 0; t3 < t2; t3 += 1) {\n    poke(M, 0, trunc(t1 + t3 + 0.00001));\n  }\n  if ((abs((peek(M, trunc(peek(V, 114) + p0 + 0.00001)) > 0 ? 1 : 0)) >= 0.00001)) {\n    t4 = f_start_voice(V, M, mq, p0, 1, 0);\n    t5 = trunc(peek(V, 111) + peek(V, 377) + 0.00001);\n    t6 = p1;\n    poke(M, t6, t5);\n    if ((abs((abs(p1 - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      t7 = trunc(peek(V, 108) + peek(V, 377) + 0.00001);\n      t8 = (peek(M, trunc(peek(V, 115) + p0 + 0.00001)) + peek(M, trunc(peek(V, 126) + p0 + 0.00001)));\n      poke(M, t8, t7);\n      r = t8;\n    }\n    else {\n      r = 0;\n    }\n  }\n  else {\n    r = 0;\n  }\n  return r;\n}\n\nf_part_sample(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0;\n  r = 0;\n  t1 = peek(M, trunc(peek(V, 107) + p0 + 0.00001));\n  poke(V, t1, 394);\n  t2 = (peek(V, 394) - 2);\n  poke(V, t2, 395);\n  t3 = peek(M, trunc(peek(V, 108) + p0 + 0.00001));\n  poke(V, t3, 396);\n  t4 = ((peek(V, 396) - peek(M, trunc(peek(V, 115) + peek(V, 394) + 0.00001))) - peek(M, trunc(peek(V, 126) + peek(V, 394) + 0.00001)));\n  poke(V, t4, 397);\n  poke(V, 0, 398);\n  poke(V, 0, 399);\n  if ((abs((peek(V, 397) >= peek(M, trunc(peek(V, 125) + peek(V, 394) + 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    t5 = peek(M, trunc(peek(M, trunc(peek(V, 112) + peek(V, 394) + 0.00001)) + peek(V, 396) + 0.00001));\n    poke(V, t5, 399);\n    t6 = peek(M, trunc(peek(M, trunc(peek(V, 113) + peek(V, 394) + 0.00001)) + peek(V, 396) + 0.00001));\n    poke(V, t6, 398);\n  }\n  else {\n    if ((abs((peek(V, 397) >= 0 ? 1 : 0)) >= 0.00001)) {\n      t7 = (((peek(M, trunc(peek(V, 115) + peek(V, 395) + 0.00001)) + peek(M, trunc(peek(V, 126) + peek(V, 394) + 0.00001))) + peek(V, 397)) + peek(M, trunc(peek(V, 120) + peek(V, 394) + 0.00001)));\n      poke(V, t7, 400);\n      if ((abs((((abs((peek(V, 400) >= 0 ? 1 : 0)) >= 0.00001) && (abs((peek(V, 400) < peek(M, trunc(peek(V, 114) + peek(V, 395) + 0.00001)) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n        t8 = ((peek(V, 397) + 0.5) / peek(M, trunc(peek(V, 125) + peek(V, 394) + 0.00001)));\n        poke(V, t8, 401);\n        t9 = cos(((peek(V, 401) * 3.141592653589793) * 0.5));\n        poke(V, t9, 402);\n        t10 = sin(((peek(V, 401) * 3.141592653589793) * 0.5));\n        poke(V, t10, 403);\n        t11 = sqrt(abs((((peek(V, 402) * peek(V, 402)) + (peek(V, 403) * peek(V, 403))) + (((2 * peek(M, trunc(peek(V, 129) + peek(V, 394) + 0.00001))) * peek(V, 402)) * peek(V, 403)))));\n        t12 = (peek(V, 403) / t11);\n        poke(V, t12, 403);\n        t13 = (peek(V, 403) * peek(M, trunc(peek(M, trunc(peek(V, 112) + peek(V, 395) + 0.00001)) + peek(V, 400) + 0.00001)));\n        poke(V, t13, 399);\n        t14 = (peek(V, 403) * peek(M, trunc(peek(M, trunc(peek(V, 113) + peek(V, 395) + 0.00001)) + peek(V, 400) + 0.00001)));\n        poke(V, t14, 398);\n      }\n    }\n  }\n  if ((abs((abs(peek(M, trunc(peek(V, 111) + p0 + 0.00001)) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t15 = peek(V, 399);\n    poke(V, t15, 404);\n    t16 = peek(V, 398);\n    poke(V, t16, 405);\n    r = t16;\n  }\n  else {\n    t17 = (peek(M, trunc(peek(M, trunc(peek(V, 112) + peek(V, 394) + 0.00001)) + peek(V, 396) + 0.00001)) - peek(V, 399));\n    poke(V, t17, 404);\n    t18 = (peek(M, trunc(peek(M, trunc(peek(V, 113) + peek(V, 394) + 0.00001)) + peek(V, 396) + 0.00001)) - peek(V, 398));\n    poke(V, t18, 405);\n    if ((abs(((peek(V, 397) + 1) >= peek(M, trunc(peek(V, 125) + peek(V, 394) + 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t19 = trunc(peek(V, 110) + p0 + 0.00001);\n      poke(M, 0, t19);\n      r = 0;\n    }\n    else {\n      r = 0;\n    }\n  }\n  return r;\n}\n\n// every sample\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0;\n  t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0;\n  t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0;\n  t49 = 0; t50 = 0; t51 = 0; t52 = 0; t53 = 0; t54 = 0; t55 = 0; t56 = 0; t57 = 0; t58 = 0; t59 = 0; t60 = 0; t61 = 0; t62 = 0; t63 = 0; t64 = 0;\n  t65 = 0; t66 = 0; t67 = 0; t68 = 0; t69 = 0; t70 = 0; t71 = 0; t72 = 0; t73 = 0; t74 = 0; t75 = 0; t76 = 0; t77 = 0; t78 = 0; t79 = 0; t80 = 0;\n  t81 = 0; t82 = 0; t83 = 0; t84 = 0; t85 = 0; t86 = 0; t87 = 0; t88 = 0; t89 = 0; t90 = 0; t91 = 0; t92 = 0; t93 = 0; t94 = 0; t95 = 0; t96 = 0;\n  moved = 0;\n  // @init and @slider, once\n  if (peek(V, 64) == 0) {\n    poke(V, slider1, 0);\n    poke(V, slider1, 65);\n    poke(V, slider2, 1);\n    poke(V, slider2, 66);\n    poke(V, slider3, 2);\n    poke(V, slider3, 67);\n    poke(V, slider4, 3);\n    poke(V, slider4, 68);\n    poke(V, slider5, 4);\n    poke(V, slider5, 69);\n    poke(V, slider6, 5);\n    poke(V, slider6, 70);\n    poke(V, slider7, 6);\n    poke(V, slider7, 71);\n    poke(V, slider8, 7);\n    poke(V, slider8, 72);\n    poke(V, slider9, 8);\n    poke(V, slider9, 73);\n    poke(V, slider10, 9);\n    poke(V, slider10, 74);\n    poke(V, slider11, 10);\n    poke(V, slider11, 75);\n    poke(V, slider12, 11);\n    poke(V, slider12, 76);\n    poke(V, slider13, 12);\n    poke(V, slider13, 77);\n    poke(V, slider14, 13);\n    poke(V, slider14, 78);\n    poke(V, slider15, 14);\n    poke(V, slider15, 79);\n    poke(V, slider16, 15);\n    poke(V, slider16, 80);\n    poke(V, slider17, 16);\n    poke(V, slider17, 81);\n    poke(V, 22222, 82);\n    poke(V, samplerate, 83);\n    poke(V, 2, 84);\n    poke(V, 32, 85);\n    poke(V, tempo, 86);\n    poke(V, ts_num, 87);\n    poke(V, ts_denom, 88);\n    poke(V, 1, 89);\n    poke(V, 1, 90);\n    poke(V, 800000, 91);\n    poke(V, 65536, 92);\n    poke(V, 4096, 93);\n    poke(V, 8, 94);\n    poke(V, 0, 95);\n    t1 = peek(V, 91);\n    poke(V, t1, 96);\n    t2 = (2 * peek(V, 91));\n    poke(V, t2, 97);\n    t3 = (3 * peek(V, 91));\n    poke(V, t3, 98);\n    t4 = (4 * peek(V, 91));\n    poke(V, t4, 99);\n    t5 = (5 * peek(V, 91));\n    poke(V, t5, 100);\n    t6 = (6 * peek(V, 91));\n    poke(V, t6, 101);\n    t7 = (7 * peek(V, 91));\n    poke(V, t7, 102);\n    t8 = (8 * peek(V, 91));\n    poke(V, t8, 103);\n    t9 = (10 * peek(V, 91));\n    poke(V, t9, 104);\n    t10 = (peek(V, 104) + peek(V, 92));\n    poke(V, t10, 105);\n    t11 = (peek(V, 105) + ((3 * 2) * peek(V, 93)));\n    poke(V, t11, 106);\n    t12 = peek(V, 106);\n    poke(V, t12, 107);\n    t13 = (peek(V, 107) + peek(V, 94));\n    poke(V, t13, 108);\n    t14 = (peek(V, 108) + peek(V, 94));\n    poke(V, t14, 109);\n    t15 = (peek(V, 109) + peek(V, 94));\n    poke(V, t15, 110);\n    t16 = (peek(V, 110) + peek(V, 94));\n    poke(V, t16, 111);\n    t17 = (peek(V, 111) + peek(V, 94));\n    poke(V, t17, 112);\n    t18 = (peek(V, 112) + 4);\n    poke(V, t18, 113);\n    t19 = (peek(V, 113) + 4);\n    poke(V, t19, 114);\n    t20 = (peek(V, 114) + 4);\n    poke(V, t20, 115);\n    t21 = (peek(V, 115) + 4);\n    poke(V, t21, 116);\n    t22 = (peek(V, 116) + 4);\n    poke(V, t22, 117);\n    t23 = (peek(V, 117) + 4);\n    poke(V, t23, 118);\n    t24 = (peek(V, 118) + 4);\n    poke(V, t24, 119);\n    t25 = (peek(V, 119) + 4);\n    poke(V, t25, 120);\n    t26 = (peek(V, 120) + 4);\n    poke(V, t26, 121);\n    t27 = (peek(V, 121) + 4);\n    poke(V, t27, 122);\n    t28 = (peek(V, 122) + 4);\n    poke(V, t28, 123);\n    t29 = (peek(V, 123) + 4);\n    poke(V, t29, 124);\n    t30 = (peek(V, 124) + 4);\n    poke(V, t30, 125);\n    t31 = (peek(V, 125) + 4);\n    poke(V, t31, 126);\n    t32 = (peek(V, 126) + 4);\n    poke(V, t32, 127);\n    t33 = (peek(V, 127) + 4);\n    poke(V, t33, 128);\n    t34 = (peek(V, 128) + 4);\n    poke(V, t34, 129);\n    t35 = (peek(V, 129) + 4);\n    poke(V, t35, 130);\n    t36 = (peek(V, 130) + 64);\n    poke(V, t36, 131);\n    poke(V, 1024, 132);\n    t37 = (peek(V, 131) + 900);\n    poke(V, t37, 133);\n    t38 = (peek(V, 133) + (4 * peek(V, 132)));\n    poke(V, t38, 134);\n    t39 = trunc(peek(V, 112) + 0.00001);\n    t40 = peek(V, 95);\n    poke(M, t40, t39);\n    t41 = trunc(peek(V, 113) + 0.00001);\n    t42 = peek(V, 96);\n    poke(M, t42, t41);\n    t43 = trunc(peek(V, 112) + 1 + 0.00001);\n    t44 = peek(V, 97);\n    poke(M, t44, t43);\n    t45 = trunc(peek(V, 113) + 1 + 0.00001);\n    t46 = peek(V, 98);\n    poke(M, t46, t45);\n    t47 = trunc(peek(V, 112) + 2 + 0.00001);\n    t48 = peek(V, 99);\n    poke(M, t48, t47);\n    t49 = trunc(peek(V, 113) + 2 + 0.00001);\n    t50 = peek(V, 100);\n    poke(M, t50, t49);\n    t51 = trunc(peek(V, 112) + 3 + 0.00001);\n    t52 = peek(V, 101);\n    poke(M, t52, t51);\n    t53 = trunc(peek(V, 113) + 3 + 0.00001);\n    t54 = peek(V, 102);\n    poke(M, t54, t53);\n    poke(V, 16773632, 135);\n    poke(V, 16774190, 136);\n    poke(V, 13747712, 137);\n    poke(V, 11120570, 138);\n    poke(V, 12633807, 139);\n    poke(V, 9410210, 140);\n    poke(V, 2303790, 141);\n    poke(V, 1711395, 142);\n    poke(V, 2764599, 143);\n    poke(V, 3817546, 144);\n    poke(V, 1316636, 145);\n    poke(V, 14541287, 146);\n    poke(V, 9081244, 147);\n    poke(V, 7173505, 148);\n    poke(V, 1119257, 149);\n    poke(V, 1843238, 150);\n    poke(V, 6581111, 151);\n    poke(V, 13781055, 152);\n    t55 = peek(V, 135);\n    poke(V, t55, 153);\n    poke(V, 11581120, 154);\n    poke(V, 16752278, 155);\n    poke(V, 100, 156);\n    poke(V, 20, 157);\n    poke(V, 126, 158);\n    poke(V, 127, 159);\n    poke(V, 10, 160);\n    poke(V, 0, 161);\n    poke(V, 1, 162);\n    poke(V, 1, 163);\n    t56 = f_shape_changed(V, M, mq);\n    if ((abs(t56) >= 0.00001)) {\n      poke(V, 1, 175);\n    }\n    poke(V, 1, 64);\n  }\n  // a moved slider runs @slider\n  moved = 0;\n  if (slider1 != peek(V, 65)) {\n    poke(V, slider1, 65);\n    poke(V, slider1, 0);\n    moved = 1;\n  }\n  if (slider2 != peek(V, 66)) {\n    poke(V, slider2, 66);\n    poke(V, slider2, 1);\n    moved = 1;\n  }\n  if (slider3 != peek(V, 67)) {\n    poke(V, slider3, 67);\n    poke(V, slider3, 2);\n    moved = 1;\n  }\n  if (slider4 != peek(V, 68)) {\n    poke(V, slider4, 68);\n    poke(V, slider4, 3);\n    moved = 1;\n  }\n  if (slider5 != peek(V, 69)) {\n    poke(V, slider5, 69);\n    poke(V, slider5, 4);\n    moved = 1;\n  }\n  if (slider6 != peek(V, 70)) {\n    poke(V, slider6, 70);\n    poke(V, slider6, 5);\n    moved = 1;\n  }\n  if (slider7 != peek(V, 71)) {\n    poke(V, slider7, 71);\n    poke(V, slider7, 6);\n    moved = 1;\n  }\n  if (slider8 != peek(V, 72)) {\n    poke(V, slider8, 72);\n    poke(V, slider8, 7);\n    moved = 1;\n  }\n  if (slider9 != peek(V, 73)) {\n    poke(V, slider9, 73);\n    poke(V, slider9, 8);\n    moved = 1;\n  }\n  if (slider10 != peek(V, 74)) {\n    poke(V, slider10, 74);\n    poke(V, slider10, 9);\n    moved = 1;\n  }\n  if (slider11 != peek(V, 75)) {\n    poke(V, slider11, 75);\n    poke(V, slider11, 10);\n    moved = 1;\n  }\n  if (slider12 != peek(V, 76)) {\n    poke(V, slider12, 76);\n    poke(V, slider12, 11);\n    moved = 1;\n  }\n  if (slider13 != peek(V, 77)) {\n    poke(V, slider13, 77);\n    poke(V, slider13, 12);\n    moved = 1;\n  }\n  if (slider14 != peek(V, 78)) {\n    poke(V, slider14, 78);\n    poke(V, slider14, 13);\n    moved = 1;\n  }\n  if (slider15 != peek(V, 79)) {\n    poke(V, slider15, 79);\n    poke(V, slider15, 14);\n    moved = 1;\n  }\n  if (slider16 != peek(V, 80)) {\n    poke(V, slider16, 80);\n    poke(V, slider16, 15);\n    moved = 1;\n  }\n  if (slider17 != peek(V, 81)) {\n    poke(V, slider17, 81);\n    poke(V, slider17, 16);\n    moved = 1;\n  }\n  if (moved != 0) {\n    t57 = f_shape_changed(V, M, mq);\n    if ((abs(t57) >= 0.00001)) {\n      poke(V, 1, 175);\n    }\n  }\n  // @block, every 32 samples\n  if (peek(V, 176) <= 0) {\n    poke(V, 32, 176);\n    poke(V, w_ui_trig_src, 177);\n    poke(V, w_ui_trig_part, 178);\n    poke(V, w_ui_trig, 179);\n    poke(V, w_ui_stop, 180);\n    poke(V, tempo, 86);\n    poke(V, play_state, 181);\n    poke(V, beat_position, 182);\n    poke(V, beat_position * 60 / max(1, tempo), 183);\n    poke(V, ts_num, 87);\n    poke(V, ts_denom, 88);\n    if ((abs(((0 - peek(V, 184)) > 0.5 ? 1 : 0)) >= 0.00001)) {\n      t58 = f_housekeeping(V, M, mq);\n    }\n    if ((abs((abs(peek(V, 179) - peek(V, 376)) < 0.00001 ? 0 : 1)) >= 0.00001)) {\n      t59 = peek(V, 179);\n      poke(V, t59, 376);\n      if ((abs((((abs(peek(V, 178)) >= 0.00001) || (abs(peek(M, trunc(peek(V, 111) + peek(V, 377) + 0.00001))) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n        t60 = f_start_part(V, M, mq, peek(V, 177), peek(V, 178));\n      }\n      else {\n        t61 = f_start_voice(V, M, mq, peek(V, 177), 1, 0);\n      }\n    }\n    if ((abs((abs(peek(V, 180) - peek(V, 380)) < 0.00001 ? 0 : 1)) >= 0.00001)) {\n      t62 = peek(V, 180);\n      poke(V, t62, 380);\n      t63 = peek(V, 110);\n      t64 = min(trunc(peek(V, 94)), 8388608);\n      for (t65 = 0; t65 < t64; t65 += 1) {\n        poke(M, 0, trunc(t63 + t65 + 0.00001));\n      }\n    }\n    t66 = 0;\n    while (t66 < 1048576) {\n      t67 = 0;\n      if (peek(V, 381) < peek(mq, 0)) {\n        t68 = 1 + 3 * eel_mod(peek(V, 381), 256);\n        t69 = peek(mq, t68);\n        t70 = peek(mq, t68 + 1);\n        t71 = peek(mq, t68 + 2);\n        poke(V, peek(V, 381) + 1, 381);\n        poke(V, 0, 382);\n        poke(V, t69, 383);\n        poke(V, t70, 384);\n        poke(V, t71, 385);\n        t67 = t69;\n      }\n      if (!(abs(t67) >= 0.00001)) {\n        break;\n      }\n      if ((abs((((abs((abs(eel_band(peek(V, 383), 240) - 144) < 0.00001 ? 1 : 0)) >= 0.00001) && (abs((peek(V, 385) > 0 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n        t72 = f_start_voice(V, M, mq, ((abs((abs(peek(V, 7) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? (2 + peek(V, 6)) : (peek(V, 7) - 1)), (peek(V, 385) / 127), peek(V, 382));\n      }\n      t66 += 1;\n    }\n    t73 = f_db2g(V, M, mq, peek(V, 8));\n    poke(V, t73, 386);\n  }\n  poke(V, peek(V, 176) - 1, 176);\n  // @sample\n  poke(V, in1, 387);\n  poke(V, in2, 388);\n  t74 = ((abs(peek(V, 9)) >= 0.00001) ? peek(V, 387) : 0);\n  poke(V, t74, 389);\n  t75 = ((abs(peek(V, 9)) >= 0.00001) ? peek(V, 388) : 0);\n  poke(V, t75, 390);\n  poke(V, 0, 391);\n  t76 = min(1048576, trunc(peek(V, 94)));\n  for (t77 = 0; t77 < t76; t77 += 1) {\n    if ((abs(peek(M, trunc(peek(V, 110) + peek(V, 391) + 0.00001))) >= 0.00001)) {\n      t78 = peek(M, trunc(peek(V, 108) + peek(V, 391) + 0.00001));\n      poke(V, t78, 392);\n      if ((abs((peek(V, 392) >= 0 ? 1 : 0)) >= 0.00001)) {\n        t79 = peek(M, trunc(peek(V, 107) + peek(V, 391) + 0.00001));\n        poke(V, t79, 393);\n        if ((abs((peek(V, 392) < peek(M, trunc(peek(V, 114) + peek(V, 393) + 0.00001)) ? 1 : 0)) >= 0.00001)) {\n          if ((abs(peek(M, trunc(peek(V, 111) + peek(V, 391) + 0.00001))) >= 0.00001)) {\n            t80 = f_part_sample(V, M, mq, peek(V, 391));\n          }\n          else {\n            t81 = peek(M, trunc(peek(M, trunc(peek(V, 112) + peek(V, 393) + 0.00001)) + peek(V, 392) + 0.00001));\n            poke(V, t81, 404);\n            t82 = peek(M, trunc(peek(M, trunc(peek(V, 113) + peek(V, 393) + 0.00001)) + peek(V, 392) + 0.00001));\n            poke(V, t82, 405);\n          }\n          t83 = ((peek(V, 404) * peek(M, trunc(peek(V, 109) + peek(V, 391) + 0.00001))) * peek(V, 386));\n          t84 = (peek(V, 389) + t83);\n          poke(V, t84, 389);\n          t85 = ((peek(V, 405) * peek(M, trunc(peek(V, 109) + peek(V, 391) + 0.00001))) * peek(V, 386));\n          t86 = (peek(V, 390) + t85);\n          poke(V, t86, 390);\n        }\n        else {\n          t87 = trunc(peek(V, 110) + peek(V, 391) + 0.00001);\n          poke(M, 0, t87);\n        }\n      }\n      t88 = trunc(peek(V, 108) + peek(V, 391) + 0.00001);\n      t89 = (peek(V, 392) + 1);\n      poke(M, t89, t88);\n    }\n    t90 = (peek(V, 391) + 1);\n    poke(V, t90, 391);\n  }\n  t91 = peek(V, 389);\n  poke(V, t91, 387);\n  t92 = peek(V, 390);\n  poke(V, t92, 388);\n  t93 = peek(M, trunc(peek(V, 110) + peek(V, 377) + 0.00001));\n  poke(V, t93, 406);\n  t94 = peek(M, trunc(peek(V, 107) + peek(V, 377) + 0.00001));\n  poke(V, t94, 407);\n  t95 = peek(M, trunc(peek(V, 111) + peek(V, 377) + 0.00001));\n  poke(V, t95, 408);\n  t96 = peek(M, trunc(peek(V, 108) + peek(V, 377) + 0.00001));\n  poke(V, t96, 409);\nout1 = peek(V, 387);\nout2 = peek(V, 388);\n",
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          520.0,
          40.0,
          22.0
         ],
         "text": "out 1"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          140.0,
          520.0,
          40.0,
          22.0
         ],
         "text": "out 2"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-1",
          0
         ],
         "destination": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-3",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          1
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-14",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      360.0,
      70.0,
      22.0
     ],
     "text": "plugout~"
    }
   },
   {
    "box": {
     "id": "obj-15",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      220.0,
      260.0,
      60.0,
      22.0
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "plugin~"
    }
   },
   {
    "box": {
     "id": "obj-16",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      420.0,
      300.0,
      160.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "buffer~ ---mq @samps 1024"
    }
   },
   {
    "box": {
     "id": "obj-17",
     "maxclass": "message",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      420.0,
      260.0,
      200.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "mqname ---mq"
    }
   },
   {
    "box": {
     "id": "obj-18",
     "maxclass": "message",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      220.0,
      220.0,
      100.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "mq ---mq"
    }
   },
   {
    "box": {
     "id": "obj-19",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      620.0,
      300.0,
      200.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "buffer~ ---mem @samps 8388608"
    }
   },
   {
    "box": {
     "id": "obj-20",
     "maxclass": "message",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      620.0,
      260.0,
      140.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "memname ---mem"
    }
   },
   {
    "box": {
     "id": "obj-21",
     "maxclass": "message",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      220.0,
      180.0,
      100.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "M ---mem"
    }
   },
   {
    "box": {
     "id": "obj-22",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      820.0,
      200.0,
      120.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "route A B"
    }
   },
   {
    "box": {
     "id": "obj-23",
     "maxclass": "live.drop",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      820.0,
      20.0,
      120.0,
      40.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      8.0,
      108.0,
      118.0,
      52.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-24",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      820.0,
      0.0,
      120.0,
      20.0
     ],
     "text": "Sample A",
     "presentation": 1,
     "presentation_rect": [
      8.0,
      90.0,
      118.0,
      18.0
     ],
     "textcolor": [
      0.867,
      0.882,
      0.906,
      1.0
     ],
     "fontsize": 10.0
    }
   },
   {
    "box": {
     "id": "obj-25",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      820.0,
      70.0,
      110.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend drop A"
    }
   },
   {
    "box": {
     "id": "obj-26",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      820.0,
      260.0,
      120.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "buffer~ ---srcA"
    }
   },
   {
    "box": {
     "id": "obj-27",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      820.0,
      300.0,
      30.0,
      22.0
     ],
     "outlettype": [
      "bang"
     ],
     "text": "t b"
    }
   },
   {
    "box": {
     "id": "obj-28",
     "maxclass": "message",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      820.0,
      340.0,
      110.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "loaded A"
    }
   },
   {
    "box": {
     "id": "obj-29",
     "maxclass": "message",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      820.0,
      380.0,
      140.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "srcname A ---srcA"
    }
   },
   {
    "box": {
     "id": "obj-30",
     "maxclass": "live.drop",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      960.0,
      20.0,
      120.0,
      40.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      134.0,
      108.0,
      118.0,
      52.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-31",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      960.0,
      0.0,
      120.0,
      20.0
     ],
     "text": "Sample B",
     "presentation": 1,
     "presentation_rect": [
      134.0,
      90.0,
      118.0,
      18.0
     ],
     "textcolor": [
      0.867,
      0.882,
      0.906,
      1.0
     ],
     "fontsize": 10.0
    }
   },
   {
    "box": {
     "id": "obj-32",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      960.0,
      70.0,
      110.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend drop B"
    }
   },
   {
    "box": {
     "id": "obj-33",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      960.0,
      260.0,
      120.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "buffer~ ---srcB"
    }
   },
   {
    "box": {
     "id": "obj-34",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      960.0,
      300.0,
      30.0,
      22.0
     ],
     "outlettype": [
      "bang"
     ],
     "text": "t b"
    }
   },
   {
    "box": {
     "id": "obj-35",
     "maxclass": "message",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      960.0,
      340.0,
      110.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "loaded B"
    }
   },
   {
    "box": {
     "id": "obj-36",
     "maxclass": "message",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      960.0,
      380.0,
      140.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "srcname B ---srcB"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-1",
      0
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      0
     ],
     "destination": [
      "obj-4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      1
     ],
     "destination": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
      0
     ],
     "destination": [
      "obj-6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      0
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      2
     ],
     "destination": [
      "obj-7",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      0
     ],
     "destination": [
      "obj-10",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      1
     ],
     "destination": [
      "obj-10",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-10",
      0
     ],
     "destination": [
      "obj-11",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      0
     ],
     "destination": [
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-13",
      0
     ],
     "destination": [
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-13",
      1
     ],
     "destination": [
      "obj-14",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      0
     ],
     "destination": [
      "obj-13",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      1
     ],
     "destination": [
      "obj-13",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      3
     ],
     "destination": [
      "obj-13",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      0
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "obj-18",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-18",
      0
     ],
     "destination": [
      "obj-13",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
      0
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "obj-21",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-21",
      0
     ],
     "destination": [
      "obj-13",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      4
     ],
     "destination": [
      "obj-22",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-23",
      0
     ],
     "destination": [
      "obj-25",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      0
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-22",
      0
     ],
     "destination": [
      "obj-26",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-26",
      1
     ],
     "destination": [
      "obj-27",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      0
     ],
     "destination": [
      "obj-28",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-28",
      0
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "obj-29",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-29",
      0
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-30",
      0
     ],
     "destination": [
      "obj-32",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      0
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-22",
      1
     ],
     "destination": [
      "obj-33",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      1
     ],
     "destination": [
      "obj-34",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-34",
      0
     ],
     "destination": [
      "obj-35",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-35",
      0
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-36",
      0
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   }
  ],
  "parameters": {
   "obj-5": [
    "state",
    "state",
    0
   ],
   "inherited_shortname": 1
  },
  "dependency_cache": [
   {
    "name": "TransientShuffler.js",
    "bootpath": ".",
    "type": "TEXT",
    "implicit": 1
   }
  ],
  "autosave": 0,
  "devicewidth": 260.0,
  "description": "",
  "digest": "",
  "tags": "",
  "style": "",
  "latency": 0,
  "is_mpe": 0
 }
}
