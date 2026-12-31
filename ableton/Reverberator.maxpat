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
     "numoutlets": 4,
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
       760.0,
       480.0
      ],
      "openinpresentation": 1,
      "toolbarvisible": 0,
      "statusbarvisible": 0,
      "enablehscroll": 0,
      "enablevscroll": 0,
      "title": "Reverberator",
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
         "numoutlets": 4,
         "patching_rect": [
          120.0,
          80.0,
          760.0,
          480.0
         ],
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "filename": "Reverberator.js",
         "parameter_enable": 0,
         "border": 0,
         "presentation": 1,
         "presentation_rect": [
          0.0,
          0.0,
          760.0,
          480.0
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
          600.0,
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
          600.0,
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
          600.0,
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
          600.0,
          30.0,
          30.0
         ],
         "text": "outlet"
        }
       },
       {
        "box": {
         "id": "obj-8",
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
         "id": "obj-9",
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
     "text": "Show Window opens Reverberator's own window.",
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
         "code": "// Reverberator \u2014 Material Reverb (Physically Modelled) - translated by ableton/kit/jsfx2gen.js. Do not edit; rebuild.\nData V(503);\nData M(524288);\nData mq(1);\nParam slider1(0, min=0, max=19);\nParam slider2(35, min=0, max=100);\nParam slider3(100, min=25, max=400);\nParam slider4(100, min=10, max=400);\nParam slider5(0, min=(-100), max=100);\nParam slider6(0, min=(-12), max=12);\nParam slider7(0, min=0, max=250);\nParam slider8(30, min=0, max=100);\nParam slider9(100, min=0, max=150);\nParam slider10(20, min=20, max=1000);\nParam slider11(20000, min=1000, max=20000);\nParam slider12(0, min=(-24), max=12);\nParam slider13(0, min=0, max=19);\nParam slider14(0, min=0, max=1);\nParam tempo(120, min=1, max=999);\nParam play_state(0, min=0, max=8);\nParam beat_position(0);\nParam ts_num(4, min=1, max=64);\nParam ts_denom(4, min=1, max=64);\n\neel_mod(a, b) { ib = trunc(abs(b)); return ib >= 1 ? trunc(abs(a)) - ib * floor(trunc(abs(a)) / ib) : 0; }\neel_bor(a, b) { return bitor(trunc(a), trunc(b)); }\neel_band(a, b) { return bitand(trunc(a), trunc(b)); }\neel_bxor(a, b) { return bitxor(trunc(a), trunc(b)); }\neel_shl(a, b) { return trunc(a) * pow(2, trunc(b)); }\neel_shr(a, b) { return floor(trunc(a) / pow(2, trunc(b))); }\n\nf_hsign(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0;\n  r = 0;\n  t1 = eel_band(p0, p1);\n  poke(V, t1, 109);\n  poke(V, 0, 110);\n  t2 = min(1048576, trunc(3));\n  for (t3 = 0; t3 < t2; t3 += 1) {\n    t4 = eel_band(peek(V, 109), 1);\n    t5 = (peek(V, 110) + t4);\n    poke(V, t5, 110);\n    t6 = eel_shr(peek(V, 109), 1);\n    poke(V, t6, 109);\n  }\n  r = (1 - (2 * eel_band(peek(V, 110), 1)));\n  return r;\n}\n\nf_jz(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0;\n  r = 0;\n  t1 = trunc(peek(V, 97) + (peek(V, 108) * 2) + 0.00001);\n  t2 = p0;\n  poke(M, t2, t1);\n  t3 = trunc(peek(V, 97) + ((peek(V, 108) * 2) + 1) + 0.00001);\n  t4 = p1;\n  poke(M, t4, t3);\n  t5 = (peek(V, 108) + 1);\n  poke(V, t5, 108);\n  r = t5;\n  return r;\n}\n\nf_ui_knob(V, M, mq, p0, p1, p2, p3, p4, p5, p6) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0;\n  r = 0;\n  t1 = trunc(peek(V, 115) + (p0 * 6) + 0.00001);\n  t2 = p1;\n  poke(M, t2, t1);\n  t3 = trunc(peek(V, 115) + ((p0 * 6) + 1) + 0.00001);\n  t4 = p2;\n  poke(M, t4, t3);\n  t5 = trunc(peek(V, 115) + ((p0 * 6) + 2) + 0.00001);\n  t6 = p3;\n  poke(M, t6, t5);\n  t7 = trunc(peek(V, 115) + ((p0 * 6) + 3) + 0.00001);\n  t8 = p4;\n  poke(M, t8, t7);\n  t9 = trunc(peek(V, 115) + ((p0 * 6) + 4) + 0.00001);\n  t10 = p5;\n  poke(M, t10, t9);\n  t11 = trunc(peek(V, 115) + ((p0 * 6) + 5) + 0.00001);\n  t12 = p6;\n  poke(M, t12, t11);\n  r = t12;\n  return r;\n}\n\nf_t60e(V, M, mq, p0, p1, p2) {\n  r = 0;\n  r = (1 / ((1 / p2) + ((p0 * p1) / 2.2)));\n  return r;\n}\n\nf_gd1(V, M, mq, p0, p1) {\n  r = 0;\n  r = ((1 - (p1 * p1)) / ((1 + ((2 * p1) * cos(p0))) + (p1 * p1)));\n  return r;\n}\n\nf_disp_diff(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0;\n  r = 0;\n  t1 = (peek(V, 206) * peek(V, 207));\n  t2 = f_gd1(V, M, mq, (peek(V, 207) * peek(V, 208)), p0);\n  t3 = f_gd1(V, M, mq, (peek(V, 207) * peek(V, 209)), p0);\n  r = (t1 * (t2 - t3));\n  return r;\n}\n\nf_disp_solve(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0;\n  r = 0;\n  if ((abs((((abs((peek(V, 206) <= 0 ? 1 : 0)) >= 0.00001) || (abs((p0 <= 0 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    r = 0;\n  }\n  else {\n    t1 = peek(V, 112);\n    poke(V, t1, 210);\n    poke(V, 0, 211);\n    t2 = f_disp_diff(V, M, mq, peek(V, 210));\n    if ((abs((t2 <= p0 ? 1 : 0)) >= 0.00001)) {\n      r = peek(V, 210);\n    }\n    else {\n      t3 = min(1048576, trunc(40));\n      for (t4 = 0; t4 < t3; t4 += 1) {\n        t5 = (0.5 * (peek(V, 210) + peek(V, 211)));\n        poke(V, t5, 212);\n        t6 = f_disp_diff(V, M, mq, peek(V, 212));\n        if ((abs((t6 > p0 ? 1 : 0)) >= 0.00001)) {\n          t7 = peek(V, 212);\n          poke(V, t7, 210);\n        }\n        else {\n          t8 = peek(V, 212);\n          poke(V, t8, 211);\n        }\n      }\n      r = (0.5 * (peek(V, 210) + peek(V, 211)));\n    }\n  }\n  return r;\n}\n\nf_op_fit(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0;\n  r = 0;\n  t1 = min(p0, 0.9999995);\n  p0 = t1;\n  t2 = min(p1, p0);\n  p1 = t2;\n  t3 = pow((p1 / p0), 2);\n  poke(V, t3, 218);\n  if ((abs((peek(V, 218) > 0.999999 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0, 219);\n    t4 = p0;\n    poke(V, t4, 220);\n    r = t4;\n  }\n  else {\n    t5 = cos(p2);\n    poke(V, t5, 221);\n    t6 = (1 - peek(V, 218));\n    poke(V, t6, 222);\n    t7 = (1 - (peek(V, 218) * peek(V, 221)));\n    poke(V, t7, 223);\n    t8 = max(0, ((peek(V, 223) * peek(V, 223)) - (peek(V, 222) * peek(V, 222))));\n    poke(V, t8, 224);\n    t9 = max(0, min(0.9995, ((peek(V, 223) - sqrt(abs(peek(V, 224)))) / peek(V, 222))));\n    poke(V, t9, 219);\n    t10 = (p0 * (1 - peek(V, 219)));\n    poke(V, t10, 220);\n    r = t10;\n  }\n  return r;\n}\n\nf_ph1(V, M, mq, p0, p1) {\n  r = 0;\n  r = (p0 - (2 * atan(((p1 * sin(p0)) / (1 + (p1 * cos(p0)))))));\n  return r;\n}\n\nf_phlp(V, M, mq, p0, p1) {\n  r = 0;\n  r = atan2((p1 * sin(p0)), (1 - (p1 * cos(p0))));\n  return r;\n}\n\nf_gdlp(V, M, mq, p0, p1) {\n  r = 0;\n  r = (((p1 * cos(p0)) - (p1 * p1)) / ((1 - ((2 * p1) * cos(p0))) + (p1 * p1)));\n  return r;\n}\n\nf_loop_energy(V, M, mq, p0, p1) {\n  t1 = 0;\n  r = 0;\n  t1 = ((1 + (p1 * p1)) - (p0 * p0));\n  poke(V, t1, 233);\n  r = ((p0 * p0) / sqrt(abs(max(1e-12, ((peek(V, 233) * peek(V, 233)) - ((4 * p1) * p1))))));\n  return r;\n}\n\nf_wg_make(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0; t49 = 0; t50 = 0; t51 = 0; t52 = 0; t53 = 0; t54 = 0; t55 = 0; t56 = 0; t57 = 0; t58 = 0; t59 = 0; t60 = 0; t61 = 0; t62 = 0; t63 = 0; t64 = 0; t65 = 0; t66 = 0; t67 = 0; t68 = 0; t69 = 0; t70 = 0; t71 = 0; t72 = 0; t73 = 0; t74 = 0; t75 = 0; t76 = 0; t77 = 0; t78 = 0; t79 = 0; t80 = 0; t81 = 0; t82 = 0; t83 = 0; t84 = 0; t85 = 0; t86 = 0; t87 = 0; t88 = 0;\n  r = 0;\n  t1 = (peek(V, 88) + (peek(V, 144) * peek(V, 87)));\n  poke(V, t1, 197);\n  if ((abs((((abs((((abs((peek(V, 144) < peek(V, 86) ? 1 : 0)) >= 0.00001) && (abs(((abs((((abs(peek(V, 138)) >= 0.00001) && (abs(peek(V, 139)) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs((((abs(peek(V, 138)) >= 0.00001) || (abs((peek(V, 144) < peek(V, 198) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    t2 = ((0.4 * peek(V, 80)) / peek(V, 193));\n    poke(V, t2, 199);\n    t3 = (peek(V, 184) * peek(V, 136));\n    poke(V, t3, 200);\n    t4 = min((peek(V, 188) * peek(V, 136)), peek(V, 199));\n    poke(V, t4, 201);\n    t5 = (peek(V, 185) / peek(V, 136));\n    poke(V, t5, 202);\n    t6 = (peek(V, 189) / peek(V, 136));\n    poke(V, t6, 203);\n    t7 = (((2 * 3.141592653589793) * peek(V, 200)) / peek(V, 80));\n    poke(V, t7, 204);\n    t8 = (((2 * 3.141592653589793) * peek(V, 201)) / peek(V, 80));\n    poke(V, t8, 205);\n    t9 = peek(V, 192);\n    poke(V, t9, 206);\n    t10 = peek(V, 193);\n    poke(V, t10, 207);\n    t11 = peek(V, 204);\n    poke(V, t11, 208);\n    t12 = peek(V, 205);\n    poke(V, t12, 209);\n    t13 = f_disp_solve(V, M, mq, ((peek(V, 202) - peek(V, 203)) * peek(V, 80)));\n    poke(V, t13, 213);\n    t14 = (peek(V, 190) * peek(V, 142));\n    poke(V, t14, 214);\n    t15 = min(peek(V, 214), ((peek(V, 191) * peek(V, 142)) * peek(V, 143)));\n    poke(V, t15, 215);\n    t16 = pow(10, (((-3) * peek(V, 202)) / peek(V, 214)));\n    poke(V, t16, 216);\n    t17 = pow(10, (((-3) * peek(V, 203)) / peek(V, 215)));\n    poke(V, t17, 217);\n    t18 = f_op_fit(V, M, mq, peek(V, 216), peek(V, 217), peek(V, 205));\n    if ((abs(peek(V, 180)) >= 0.00001)) {\n      t19 = ((((2 * 3.141592653589793) * peek(V, 183)) * peek(V, 136)) / peek(V, 80));\n      poke(V, t19, 225);\n      t20 = peek(V, 181);\n      t21 = peek(V, 192);\n      t22 = f_ph1(V, M, mq, (peek(V, 193) * peek(V, 225)), peek(V, 213));\n      t23 = (t20 - (t21 * t22));\n      t24 = f_phlp(V, M, mq, peek(V, 225), peek(V, 219));\n      t25 = (t23 - t24);\n      poke(V, t25, 226);\n      t26 = (peek(V, 226) / peek(V, 225));\n      poke(V, t26, 227);\n    }\n    else {\n      t27 = peek(V, 205);\n      poke(V, t27, 225);\n      t28 = (peek(V, 203) * peek(V, 80));\n      t29 = (peek(V, 192) * peek(V, 193));\n      t30 = f_gd1(V, M, mq, (peek(V, 193) * peek(V, 205)), peek(V, 213));\n      t31 = (t28 - (t29 * t30));\n      t32 = f_gdlp(V, M, mq, peek(V, 205), peek(V, 219));\n      t33 = (t31 - t32);\n      poke(V, t33, 227);\n    }\n    t34 = floor((peek(V, 227) - 0.5));\n    poke(V, t34, 228);\n    if ((abs((peek(V, 228) < 2 ? 1 : 0)) >= 0.00001)) {\n      poke(V, 2, 228);\n    }\n    t35 = (peek(V, 227) - peek(V, 228));\n    poke(V, t35, 229);\n    if ((abs((peek(V, 229) < 0.1 ? 1 : 0)) >= 0.00001)) {\n      poke(V, 0.1, 229);\n    }\n    t36 = ((1 - peek(V, 229)) / (1 + peek(V, 229)));\n    poke(V, t36, 230);\n    if ((abs(peek(V, 180)) >= 0.00001)) {\n      t37 = min(1048576, trunc(3));\n      for (t38 = 0; t38 < t37; t38 += 1) {\n        t39 = (peek(V, 227) - peek(V, 228));\n        t40 = f_ph1(V, M, mq, peek(V, 225), peek(V, 230));\n        t41 = (t39 - (t40 / peek(V, 225)));\n        t42 = (peek(V, 229) + t41);\n        poke(V, t42, 229);\n        t43 = max(0.1, min(1.9, peek(V, 229)));\n        poke(V, t43, 229);\n        t44 = ((1 - peek(V, 229)) / (1 + peek(V, 229)));\n        poke(V, t44, 230);\n      }\n    }\n    if ((abs(peek(V, 138)) >= 0.00001)) {\n      t45 = ((peek(V, 228) + 8) + ceil((peek(V, 219) / (1 - peek(V, 219)))));\n      poke(V, t45, 231);\n      t46 = ((2 * peek(V, 192)) * peek(V, 193));\n      poke(V, t46, 232);\n      if ((abs((((abs(((peek(V, 140) + peek(V, 231)) < peek(V, 101) ? 1 : 0)) >= 0.00001) && (abs(((peek(V, 141) + peek(V, 232)) < peek(V, 99) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n        t47 = trunc(peek(V, 197) + 0.00001);\n        t48 = peek(V, 140);\n        poke(M, t48, t47);\n        t49 = trunc(peek(V, 197) + 1 + 0.00001);\n        t50 = peek(V, 231);\n        poke(M, t50, t49);\n        t51 = trunc(peek(V, 197) + 2 + 0.00001);\n        poke(M, 0, t51);\n        t52 = peek(V, 231);\n        t53 = (peek(V, 140) + t52);\n        poke(V, t53, 140);\n        t54 = trunc(peek(V, 197) + 13 + 0.00001);\n        t55 = peek(V, 141);\n        poke(M, t55, t54);\n        t56 = peek(V, 232);\n        t57 = (peek(V, 141) + t56);\n        poke(V, t57, 141);\n        t58 = trunc(peek(V, 197) + 5 + 0.00001);\n        t59 = trunc(peek(V, 197) + 6 + 0.00001);\n        t60 = trunc(peek(V, 197) + 9 + 0.00001);\n        poke(M, 0, t60);\n        poke(M, 0, t59);\n        poke(M, 0, t58);\n      }\n      else {\n        poke(V, 1, 139);\n      }\n    }\n    else {\n      t61 = min(peek(V, 228), (peek(M, trunc(peek(V, 197) + 1 + 0.00001)) - 2));\n      poke(V, t61, 228);\n    }\n    if ((abs(((abs((((abs(peek(V, 138)) >= 0.00001) && (abs(peek(V, 139)) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? 0 : 1)) >= 0.00001)) {\n      t62 = trunc(peek(V, 197) + 3 + 0.00001);\n      t63 = peek(V, 228);\n      poke(M, t63, t62);\n      t64 = trunc(peek(V, 197) + 4 + 0.00001);\n      t65 = peek(V, 230);\n      poke(M, t65, t64);\n      t66 = trunc(peek(V, 197) + 21 + 0.00001);\n      t67 = (peek(V, 220) * peek(V, 182));\n      poke(M, t67, t66);\n      t68 = trunc(peek(V, 197) + 22 + 0.00001);\n      t69 = peek(V, 219);\n      poke(M, t69, t68);\n      t70 = trunc(peek(V, 197) + 10 + 0.00001);\n      t71 = peek(V, 192);\n      poke(M, t71, t70);\n      t72 = trunc(peek(V, 197) + 11 + 0.00001);\n      t73 = peek(V, 213);\n      poke(M, t73, t72);\n      t74 = trunc(peek(V, 197) + 12 + 0.00001);\n      t75 = peek(V, 193);\n      poke(M, t75, t74);\n      t76 = trunc(peek(V, 197) + 14 + 0.00001);\n      t77 = peek(V, 194);\n      poke(M, t77, t76);\n      t78 = trunc(peek(V, 197) + 15 + 0.00001);\n      t79 = peek(V, 195);\n      poke(M, t79, t78);\n      t80 = trunc(peek(V, 197) + 16 + 0.00001);\n      t81 = peek(V, 196);\n      poke(M, t81, t80);\n      t82 = trunc(peek(V, 197) + 17 + 0.00001);\n      t83 = f_loop_energy(V, M, mq, peek(V, 220), peek(V, 219));\n      poke(M, t83, t82);\n      t84 = trunc(peek(V, 197) + 18 + 0.00001);\n      t85 = ((abs(peek(V, 180)) >= 0.00001) ? (peek(V, 183) * peek(V, 136)) : 0);\n      poke(M, t85, t84);\n      t86 = trunc(peek(V, 197) + 19 + 0.00001);\n      t87 = peek(V, 214);\n      poke(M, t87, t86);\n      t88 = (peek(V, 144) + 1);\n      poke(V, t88, 144);\n      r = t88;\n    }\n    else {\n      r = 0;\n    }\n  }\n  else {\n    r = 0;\n  }\n  return r;\n}\n\nf_string_add(V, M, mq, p0, p1, p2, p3, p4, p5, p6, p7, p8) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0;\n  r = 0;\n  poke(V, 1, 180);\n  t1 = (2 * 3.141592653589793);\n  poke(V, t1, 181);\n  poke(V, 1, 182);\n  t2 = (p0 * sqrt(abs((1 + p1))));\n  poke(V, t2, 183);\n  t3 = peek(V, 183);\n  poke(V, t3, 184);\n  t4 = (sqrt(abs((1 + p1))) / (p0 * (1 + (2 * p1))));\n  poke(V, t4, 185);\n  t5 = min(4000, ((0.3 * peek(V, 80)) / (peek(V, 136) * p5)));\n  poke(V, t5, 186);\n  t6 = (peek(V, 186) / p0);\n  poke(V, t6, 187);\n  t7 = min(1048576, trunc(30));\n  for (t8 = 0; t8 < t7; t8 += 1) {\n    t9 = (0.5 * (peek(V, 187) + (peek(V, 186) / (p0 * sqrt(abs((1 + ((p1 * peek(V, 187)) * peek(V, 187)))))))));\n    poke(V, t9, 187);\n  }\n  t10 = max(peek(V, 187), 2);\n  poke(V, t10, 187);\n  t11 = ((peek(V, 187) * p0) * sqrt(abs((1 + ((p1 * peek(V, 187)) * peek(V, 187))))));\n  poke(V, t11, 188);\n  t12 = (sqrt(abs((1 + ((p1 * peek(V, 187)) * peek(V, 187))))) / (p0 * (1 + (((2 * p1) * peek(V, 187)) * peek(V, 187)))));\n  poke(V, t12, 189);\n  t13 = f_t60e(V, M, mq, peek(V, 184), p2, p3);\n  poke(V, t13, 190);\n  t14 = f_t60e(V, M, mq, peek(V, 188), p2, p3);\n  poke(V, t14, 191);\n  t15 = p4;\n  poke(V, t15, 192);\n  t16 = p5;\n  poke(V, t16, 193);\n  t17 = p6;\n  poke(V, t17, 194);\n  t18 = p7;\n  poke(V, t18, 195);\n  t19 = p8;\n  poke(V, t19, 196);\n  t20 = f_wg_make(V, M, mq);\n  r = t20;\n  return r;\n}\n\nf_wire_add(V, M, mq, p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11) {\n  t1 = 0; t2 = 0;\n  r = 0;\n  t1 = ((((p3 * 3.141592653589793) * p1) * p1) / 4);\n  poke(V, t1, 179);\n  t2 = f_string_add(V, M, mq, (sqrt(abs((p2 / peek(V, 179)))) / (2 * p0)), (((pow(3.141592653589793, 3) * p4) * pow(p1, 4)) / (((64 * p2) * p0) * p0)), p5, p6, p7, p8, p9, p10, p11);\n  r = t2;\n  return r;\n}\n\nf_brt(V, M, mq, p0) {\n  t1 = 0;\n  r = 0;\n  t1 = (log((max(p0, 1) / 500)) / log(8));\n  poke(V, t1, 240);\n  r = pow(peek(V, 143), max(0, min(1, peek(V, 240))));\n  return r;\n}\n\nf_mode_add(V, M, mq, p0, p1, p2, p3, p4, p5) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0;\n  r = 0;\n  t1 = sqrt(abs(((p0 * p0) + (peek(V, 147) * peek(V, 147)))));\n  p0 = t1;\n  t2 = (p0 * peek(V, 136));\n  poke(V, t2, 237);\n  if ((abs((((abs((((abs((((abs((peek(V, 237) > 16 ? 1 : 0)) >= 0.00001) && (abs((peek(V, 237) < (0.45 * peek(V, 80)) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs((peek(V, 145) < peek(V, 89) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs((((abs(peek(V, 138)) >= 0.00001) || (abs((peek(V, 145) < peek(V, 238) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    t3 = (peek(V, 91) + (peek(V, 145) * peek(V, 90)));\n    poke(V, t3, 239);\n    t4 = f_t60e(V, M, mq, p0, p1, p2);\n    t5 = (t4 * peek(V, 142));\n    t6 = f_brt(V, M, mq, peek(V, 237));\n    t7 = (t5 * t6);\n    poke(V, t7, 241);\n    t8 = exp(((-6.907755) / (peek(V, 241) * peek(V, 80))));\n    poke(V, t8, 242);\n    t9 = min(peek(V, 242), 0.9999999);\n    poke(V, t9, 242);\n    t10 = (((2 * 3.141592653589793) * peek(V, 237)) / peek(V, 80));\n    poke(V, t10, 243);\n    t11 = trunc(peek(V, 239) + 0.00001);\n    t12 = ((2 * peek(V, 242)) * cos(peek(V, 243)));\n    poke(M, t12, t11);\n    t13 = trunc(peek(V, 239) + 1 + 0.00001);\n    t14 = (peek(V, 242) * peek(V, 242));\n    poke(M, t14, t13);\n    if ((abs(peek(V, 138)) >= 0.00001)) {\n      t15 = trunc(peek(V, 239) + 2 + 0.00001);\n      poke(M, 0, t15);\n      t16 = trunc(peek(V, 239) + 3 + 0.00001);\n      poke(M, 0, t16);\n    }\n    t17 = trunc(peek(V, 239) + 4 + 0.00001);\n    t18 = ((p3 * p4) * sin(peek(V, 243)));\n    poke(M, t18, t17);\n    t19 = trunc(peek(V, 239) + 5 + 0.00001);\n    t20 = ((p3 * p5) * sin(peek(V, 243)));\n    poke(M, t20, t19);\n    t21 = trunc(peek(V, 239) + 6 + 0.00001);\n    t22 = (((2 * peek(V, 242)) * peek(V, 243)) * sin(peek(V, 243)));\n    poke(M, t22, t21);\n    t23 = trunc(peek(V, 239) + 7 + 0.00001);\n    t24 = (p3 * p4);\n    poke(M, t24, t23);\n    t25 = trunc(peek(V, 239) + 8 + 0.00001);\n    t26 = (p3 * p5);\n    poke(M, t26, t25);\n    t27 = trunc(peek(V, 239) + 9 + 0.00001);\n    t28 = peek(V, 242);\n    poke(M, t28, t27);\n    t29 = trunc(peek(V, 239) + 10 + 0.00001);\n    t30 = peek(V, 237);\n    poke(M, t30, t29);\n    t31 = trunc(peek(V, 239) + 11 + 0.00001);\n    t32 = peek(V, 241);\n    poke(M, t32, t31);\n    t33 = (peek(V, 145) + 1);\n    poke(V, t33, 145);\n    r = t33;\n  }\n  else {\n    r = 0;\n  }\n  return r;\n}\n\nf_fdn_setup(V, M, mq, p0, p1, p2, p3, p4) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0; t49 = 0; t50 = 0; t51 = 0; t52 = 0; t53 = 0; t54 = 0; t55 = 0; t56 = 0; t57 = 0; t58 = 0; t59 = 0; t60 = 0; t61 = 0; t62 = 0; t63 = 0; t64 = 0; t65 = 0; t66 = 0; t67 = 0; t68 = 0; t69 = 0;\n  r = 0;\n  t1 = (p1 * peek(V, 142));\n  poke(V, t1, 244);\n  t2 = peek(V, 244);\n  poke(V, t2, 245);\n  t3 = (p0 / peek(V, 136));\n  poke(V, t3, 246);\n  t4 = min((p0 / peek(V, 136)), ((0.3 * p1) * peek(V, 135)));\n  poke(V, t4, 247);\n  t5 = max(0.004, min(3, peek(V, 247)));\n  poke(V, t5, 247);\n  t6 = min((4000 * peek(V, 136)), (0.4 * peek(V, 80)));\n  poke(V, t6, 248);\n  t7 = (((2 * 3.141592653589793) * peek(V, 248)) / peek(V, 80));\n  poke(V, t7, 249);\n  poke(V, 0, 250);\n  poke(V, 0, 251);\n  t8 = min(1048576, trunc(8));\n  for (t9 = 0; t9 < t8; t9 += 1) {\n    t10 = trunc(peek(V, 94) + peek(V, 251) + 0.00001);\n    t11 = exp((((p4 * 0.8) * (peek(V, 251) - 3.5)) / 3.5));\n    poke(M, t11, t10);\n    t12 = peek(M, trunc(peek(V, 94) + peek(V, 251) + 0.00001));\n    t13 = (peek(V, 250) + t12);\n    poke(V, t13, 250);\n    t14 = (peek(V, 251) + 1);\n    poke(V, t14, 251);\n  }\n  t15 = peek(V, 93);\n  poke(V, t15, 252);\n  poke(V, 0, 251);\n  t16 = peek(V, 148);\n  poke(V, t16, 253);\n  poke(V, 1, 146);\n  t17 = min(1048576, trunc(8));\n  r = 0;\n  for (t18 = 0; t18 < t17; t18 += 1) {\n    t19 = ((peek(V, 247) * peek(M, trunc(peek(V, 94) + peek(V, 251) + 0.00001))) / peek(V, 250));\n    poke(V, t19, 254);\n    t20 = (peek(V, 254) * p3);\n    poke(V, t20, 255);\n    t21 = peek(V, 253);\n    poke(V, t21, 206);\n    poke(V, 1, 207);\n    t22 = ((((2 * 3.141592653589793) * 200) * peek(V, 136)) / peek(V, 80));\n    poke(V, t22, 208);\n    t23 = peek(V, 249);\n    poke(V, t23, 209);\n    t24 = f_disp_solve(V, M, mq, ((peek(V, 255) - peek(V, 254)) * peek(V, 80)));\n    poke(V, t24, 256);\n    t25 = (peek(V, 254) * peek(V, 80));\n    t26 = peek(V, 253);\n    t27 = f_gd1(V, M, mq, peek(V, 249), peek(V, 256));\n    t28 = (floor(((t25 - (t26 * t27)) + 0.5)) + peek(V, 251));\n    poke(V, t28, 257);\n    if ((abs((peek(V, 257) < 2 ? 1 : 0)) >= 0.00001)) {\n      poke(V, 2, 257);\n    }\n    t29 = eel_bor(peek(V, 257), 1);\n    poke(V, t29, 257);\n    t30 = peek(V, 257);\n    t31 = peek(V, 253);\n    t32 = f_gd1(V, M, mq, 0, peek(V, 256));\n    t33 = (t30 + (t31 * t32));\n    poke(V, t33, 258);\n    t34 = peek(V, 257);\n    t35 = peek(V, 253);\n    t36 = f_gd1(V, M, mq, peek(V, 249), peek(V, 256));\n    t37 = (t34 + (t35 * t36));\n    poke(V, t37, 259);\n    t38 = min(peek(V, 244), ((p2 * peek(V, 142)) * peek(V, 143)));\n    poke(V, t38, 260);\n    t39 = f_op_fit(V, M, mq, pow(10, (((-3) * peek(V, 258)) / (peek(V, 244) * peek(V, 80)))), pow(10, (((-3) * peek(V, 259)) / (peek(V, 260) * peek(V, 80)))), peek(V, 249));\n    if ((abs(peek(V, 138)) >= 0.00001)) {\n      t40 = (peek(V, 257) + 8);\n      poke(V, t40, 261);\n      if ((abs((((abs(((peek(V, 140) + peek(V, 261)) < peek(V, 101) ? 1 : 0)) >= 0.00001) && (abs(((peek(V, 141) + (2 * peek(V, 253))) < peek(V, 99) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n        t41 = trunc(peek(V, 252) + 0.00001);\n        t42 = peek(V, 140);\n        poke(M, t42, t41);\n        t43 = trunc(peek(V, 252) + 1 + 0.00001);\n        t44 = peek(V, 261);\n        poke(M, t44, t43);\n        t45 = trunc(peek(V, 252) + 2 + 0.00001);\n        poke(M, 0, t45);\n        t46 = trunc(peek(V, 252) + 6 + 0.00001);\n        poke(M, 0, t46);\n        t47 = peek(V, 261);\n        t48 = (peek(V, 140) + t47);\n        poke(V, t48, 140);\n        t49 = trunc(peek(V, 252) + 9 + 0.00001);\n        t50 = peek(V, 141);\n        poke(M, t50, t49);\n        t51 = (2 * peek(V, 253));\n        t52 = (peek(V, 141) + t51);\n        poke(V, t52, 141);\n      }\n      else {\n        poke(V, 0, 146);\n      }\n    }\n    else {\n      t53 = peek(V, 262);\n      poke(V, t53, 146);\n      t54 = min(peek(V, 257), (peek(M, trunc(peek(V, 252) + 1 + 0.00001)) - 2));\n      poke(V, t54, 257);\n    }\n    t55 = trunc(peek(V, 252) + 3 + 0.00001);\n    t56 = peek(V, 257);\n    poke(M, t56, t55);\n    t57 = trunc(peek(V, 252) + 11 + 0.00001);\n    t58 = peek(V, 220);\n    poke(M, t58, t57);\n    t59 = trunc(peek(V, 252) + 12 + 0.00001);\n    t60 = peek(V, 219);\n    poke(M, t60, t59);\n    t61 = trunc(peek(V, 252) + 7 + 0.00001);\n    t62 = peek(V, 253);\n    poke(M, t62, t61);\n    t63 = trunc(peek(V, 252) + 8 + 0.00001);\n    t64 = peek(V, 256);\n    poke(M, t64, t63);\n    t65 = trunc(peek(V, 252) + 10 + 0.00001);\n    t66 = f_loop_energy(V, M, mq, peek(V, 220), peek(V, 219));\n    poke(M, t66, t65);\n    t67 = peek(V, 92);\n    t68 = (peek(V, 252) + t67);\n    poke(V, t68, 252);\n    t69 = (peek(V, 251) + 1);\n    poke(V, t69, 251);\n    r = t69;\n  }\n  return r;\n}\n\nf_chirp_add(V, M, mq, p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0;\n  r = 0;\n  poke(V, 0, 180);\n  poke(V, 1, 182);\n  t1 = (2 * 3.141592653589793);\n  poke(V, t1, 181);\n  t2 = p0;\n  poke(V, t2, 183);\n  t3 = p0;\n  poke(V, t3, 184);\n  t4 = p1;\n  poke(V, t4, 185);\n  t5 = p2;\n  poke(V, t5, 188);\n  t6 = p3;\n  poke(V, t6, 189);\n  t7 = p4;\n  poke(V, t7, 190);\n  t8 = p5;\n  poke(V, t8, 191);\n  t9 = p6;\n  poke(V, t9, 192);\n  t10 = max(1, floor(((peek(V, 80) / 12000) + 0.5)));\n  poke(V, t10, 193);\n  t11 = p7;\n  poke(V, t11, 194);\n  t12 = p8;\n  poke(V, t12, 195);\n  t13 = p9;\n  poke(V, t13, 196);\n  poke(V, (-0.72), 112);\n  t14 = f_wg_make(V, M, mq);\n  poke(V, (-0.9), 112);\n  r = (-0.9);\n  return r;\n}\n\nf_plate_density(V, M, mq, p0, p1, p2) {\n  r = 0;\n  r = ((0.5 * p0) * sqrt(abs((p1 / p2))));\n  return r;\n}\n\nf_tube_alpha(V, M, mq, p0, p1) {\n  r = 0;\n  r = ((sqrt(abs((3.141592653589793 * p0))) * peek(V, 107)) / (p1 * peek(V, 102)));\n  return r;\n}\n\nf_tube_add(V, M, mq, p0, p1, p2, p3, p4, p5, p6) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0;\n  r = 0;\n  t1 = (p0 + ((p2 * 0.6133) * p1));\n  poke(V, t1, 271);\n  t2 = ((abs((abs(p2 - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.5 : 1);\n  poke(V, t2, 272);\n  t3 = ((peek(V, 272) * peek(V, 102)) / (2 * peek(V, 271)));\n  poke(V, t3, 273);\n  t4 = min(1048576, trunc(8));\n  for (t5 = 0; t5 < t4; t5 += 1) {\n    t6 = ((peek(V, 272) * peek(V, 102)) / (2 * peek(V, 271)));\n    t7 = f_tube_alpha(V, M, mq, peek(V, 273), p1);\n    t8 = (t6 / (1 + ((t7 * peek(V, 102)) / ((2 * 3.141592653589793) * peek(V, 273)))));\n    poke(V, t8, 273);\n  }\n  poke(V, 1, 180);\n  t9 = ((abs((abs(p2 - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 3.141592653589793 : (2 * 3.141592653589793));\n  poke(V, t9, 181);\n  t10 = ((abs((abs(p2 - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? (-1) : 1);\n  poke(V, t10, 182);\n  t11 = peek(V, 273);\n  poke(V, t11, 183);\n  t12 = peek(V, 273);\n  poke(V, t12, 184);\n  t13 = min(4000, ((0.3 * peek(V, 80)) / peek(V, 136)));\n  poke(V, t13, 274);\n  t14 = peek(V, 274);\n  poke(V, t14, 188);\n  t15 = (2 * peek(V, 271));\n  t16 = (1 / peek(V, 102));\n  t17 = f_tube_alpha(V, M, mq, peek(V, 273), p1);\n  t18 = (t15 * (t16 + (t17 / ((4 * 3.141592653589793) * peek(V, 273)))));\n  poke(V, t18, 185);\n  t19 = (2 * peek(V, 271));\n  t20 = (1 / peek(V, 102));\n  t21 = f_tube_alpha(V, M, mq, peek(V, 274), p1);\n  t22 = (t19 * (t20 + (t21 / ((4 * 3.141592653589793) * peek(V, 274)))));\n  poke(V, t22, 189);\n  t23 = ((((2 * 3.141592653589793) * peek(V, 273)) * p1) / peek(V, 102));\n  poke(V, t23, 275);\n  t24 = exp(((((-0.5) * peek(V, 275)) * peek(V, 275)) * p2));\n  poke(V, t24, 276);\n  t25 = ((((2 * 3.141592653589793) * peek(V, 274)) * p1) / peek(V, 102));\n  poke(V, t25, 275);\n  t26 = exp(((((-0.5) * peek(V, 275)) * peek(V, 275)) * p2));\n  poke(V, t26, 277);\n  t27 = (((-2) * peek(V, 271)) * p3);\n  t28 = f_tube_alpha(V, M, mq, peek(V, 273), p1);\n  t29 = (exp((t27 * t28)) * peek(V, 276));\n  poke(V, t29, 278);\n  t30 = (((-2) * peek(V, 271)) * p3);\n  t31 = f_tube_alpha(V, M, mq, peek(V, 274), p1);\n  t32 = (exp((t30 * t31)) * peek(V, 277));\n  poke(V, t32, 279);\n  t33 = (((-6.9078) * peek(V, 185)) / log(min(peek(V, 278), 0.99999)));\n  poke(V, t33, 190);\n  t34 = (((-6.9078) * peek(V, 189)) / log(max(min(peek(V, 279), 0.99999), 0.000001)));\n  poke(V, t34, 191);\n  poke(V, 2, 192);\n  poke(V, 1, 193);\n  t35 = p4;\n  poke(V, t35, 194);\n  t36 = p5;\n  poke(V, t36, 195);\n  t37 = p6;\n  poke(V, t37, 196);\n  t38 = f_wg_make(V, M, mq);\n  r = t38;\n  return r;\n}\n\nf_ring_modes(V, M, mq, p0, p1, p2, p3, p4, p5, p6, p7, p8) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0;\n  r = 0;\n  t1 = (((p1 / ((p0 * p0) * sqrt(abs(12)))) * sqrt(abs((p2 / (p3 * (1 - (p4 * p4))))))) / (2 * 3.141592653589793));\n  poke(V, t1, 280);\n  poke(V, 2, 281);\n  t2 = min(1048576, trunc((p7 - 1)));\n  r = 0;\n  for (t3 = 0; t3 < t2; t3 += 1) {\n    t4 = (((peek(V, 280) * peek(V, 281)) * ((peek(V, 281) * peek(V, 281)) - 1)) / sqrt(abs(((peek(V, 281) * peek(V, 281)) + 1))));\n    poke(V, t4, 282);\n    t5 = f_mode_add(V, M, mq, peek(V, 282), p5, p6, (p8 / sqrt(abs(peek(V, 281)))), cos((peek(V, 281) * 0.5)), cos((peek(V, 281) * 2.2)));\n    t6 = f_mode_add(V, M, mq, (peek(V, 282) * 1.004), p5, p6, (p8 / sqrt(abs(peek(V, 281)))), sin((peek(V, 281) * 0.5)), sin((peek(V, 281) * 2.2)));\n    t7 = (peek(V, 281) + 1);\n    poke(V, t7, 281);\n    r = t7;\n  }\n  return r;\n}\n\nf_plate_modes(V, M, mq, p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0;\n  r = 0;\n  poke(V, 0, 283);\n  poke(V, 1, 284);\n  t1 = min(1048576, trunc(14));\n  for (t2 = 0; t2 < t1; t2 += 1) {\n    poke(V, 1, 285);\n    t3 = min(1048576, trunc(14));\n    for (t4 = 0; t4 < t3; t4 += 1) {\n      t5 = trunc(peek(V, 96) + (peek(V, 283) * 3) + 0.00001);\n      t6 = ((0.5 * 3.141592653589793) * sqrt(abs(((((p3 * pow((peek(V, 284) / p0), 4)) + ((2 * p5) * pow(((peek(V, 284) * peek(V, 285)) / (p0 * p1)), 2))) + (p4 * pow((peek(V, 285) / p1), 4))) / p2))));\n      poke(M, t6, t5);\n      t7 = trunc(peek(V, 96) + ((peek(V, 283) * 3) + 1) + 0.00001);\n      t8 = peek(V, 284);\n      poke(M, t8, t7);\n      t9 = trunc(peek(V, 96) + ((peek(V, 283) * 3) + 2) + 0.00001);\n      t10 = peek(V, 285);\n      poke(M, t10, t9);\n      t11 = (peek(V, 283) + 1);\n      poke(V, t11, 283);\n      t12 = (peek(V, 285) + 1);\n      poke(V, t12, 285);\n    }\n    t13 = (peek(V, 284) + 1);\n    poke(V, t13, 284);\n  }\n  poke(V, 0, 286);\n  t14 = min(1048576, trunc(p8));\n  r = 0;\n  for (t15 = 0; t15 < t14; t15 += 1) {\n    t16 = pow(10, 30);\n    poke(V, t16, 287);\n    poke(V, (-1), 288);\n    poke(V, 0, 289);\n    t17 = min(1048576, trunc(196));\n    for (t18 = 0; t18 < t17; t18 += 1) {\n      if ((abs((peek(M, trunc(peek(V, 96) + (peek(V, 289) * 3) + 0.00001)) < peek(V, 287) ? 1 : 0)) >= 0.00001)) {\n        t19 = peek(M, trunc(peek(V, 96) + (peek(V, 289) * 3) + 0.00001));\n        poke(V, t19, 287);\n        t20 = peek(V, 289);\n        poke(V, t20, 288);\n      }\n      t21 = (peek(V, 289) + 1);\n      poke(V, t21, 289);\n    }\n    if ((abs((peek(V, 288) >= 0 ? 1 : 0)) >= 0.00001)) {\n      t22 = peek(M, trunc(peek(V, 96) + ((peek(V, 288) * 3) + 1) + 0.00001));\n      poke(V, t22, 284);\n      t23 = peek(M, trunc(peek(V, 96) + ((peek(V, 288) * 3) + 2) + 0.00001));\n      poke(V, t23, 285);\n      t24 = trunc(peek(V, 96) + (peek(V, 288) * 3) + 0.00001);\n      t25 = pow(10, 31);\n      poke(M, t25, t24);\n      if ((abs((abs(peek(V, 286) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        t26 = peek(V, 287);\n        poke(V, t26, 286);\n      }\n      t27 = ((sin(((peek(V, 284) * 3.141592653589793) * 0.37)) * sin(((peek(V, 285) * 3.141592653589793) * 0.43))) * pow((peek(V, 287) / peek(V, 286)), (-p9)));\n      poke(V, t27, 290);\n      t28 = f_mode_add(V, M, mq, peek(V, 287), p6, p7, peek(V, 290), (sin(((peek(V, 284) * 3.141592653589793) * 0.21)) * sin(((peek(V, 285) * 3.141592653589793) * 0.64))), (sin(((peek(V, 284) * 3.141592653589793) * 0.74)) * sin(((peek(V, 285) * 3.141592653589793) * 0.27))));\n      r = t28;\n    }\n    else {\n      r = 0;\n    }\n  }\n  return r;\n}\n\nf_besj(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0;\n  r = 0;\n  t1 = (0.5 * p1);\n  poke(V, t1, 298);\n  poke(V, 1, 299);\n  poke(V, 1, 300);\n  t2 = min(1048576, trunc(p0));\n  for (t3 = 0; t3 < t2; t3 += 1) {\n    t4 = (peek(V, 298) / peek(V, 300));\n    t5 = (peek(V, 299) * t4);\n    poke(V, t5, 299);\n    t6 = (peek(V, 300) + 1);\n    poke(V, t6, 300);\n  }\n  t7 = peek(V, 299);\n  poke(V, t7, 301);\n  poke(V, 1, 300);\n  t8 = min(1048576, trunc(40));\n  for (t9 = 0; t9 < t8; t9 += 1) {\n    t10 = (((-peek(V, 298)) * peek(V, 298)) / (peek(V, 300) * (peek(V, 300) + p0)));\n    t11 = (peek(V, 299) * t10);\n    poke(V, t11, 299);\n    t12 = peek(V, 299);\n    t13 = (peek(V, 301) + t12);\n    poke(V, t13, 301);\n    t14 = (peek(V, 300) + 1);\n    poke(V, t14, 300);\n  }\n  r = peek(V, 301);\n  return r;\n}\n\nf_membrane_modes(V, M, mq, p0, p1, p2, p3, p4, p5, p6, p7) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0;\n  r = 0;\n  poke(V, 0, 291);\n  poke(V, 0, 292);\n  t1 = min(1048576, trunc(min(p5, 24)));\n  r = 0;\n  for (t2 = 0; t2 < t1; t2 += 1) {\n    t3 = peek(M, trunc(peek(V, 97) + (peek(V, 291) * 2) + 0.00001));\n    poke(V, t3, 293);\n    t4 = peek(M, trunc(peek(V, 97) + ((peek(V, 291) * 2) + 1) + 0.00001));\n    poke(V, t4, 294);\n    t5 = (((2 * peek(V, 103)) * p0) / peek(V, 293));\n    poke(V, t5, 295);\n    t6 = ((peek(V, 293) / ((2 * 3.141592653589793) * p0)) * sqrt(abs((p1 / (p2 + peek(V, 295))))));\n    poke(V, t6, 296);\n    if ((abs((abs(peek(V, 292) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      t7 = peek(V, 296);\n      poke(V, t7, 292);\n    }\n    t8 = (p3 + ((p7 * peek(V, 295)) / (p2 + peek(V, 295))));\n    poke(V, t8, 297);\n    t9 = f_besj(V, M, mq, peek(V, 294), (peek(V, 293) * 0.3));\n    t10 = ((t9 * cos((peek(V, 294) * 0.8))) * pow((peek(V, 296) / peek(V, 292)), (-p6)));\n    poke(V, t10, 302);\n    t11 = peek(V, 296);\n    t12 = peek(V, 297);\n    t13 = p4;\n    t14 = peek(V, 302);\n    t15 = f_besj(V, M, mq, peek(V, 294), (peek(V, 293) * 0.55));\n    t16 = (t15 * cos((peek(V, 294) * 0.2)));\n    t17 = f_besj(V, M, mq, peek(V, 294), (peek(V, 293) * 0.45));\n    t18 = f_mode_add(V, M, mq, t11, t12, t13, t14, t16, (t17 * cos((peek(V, 294) * 2))));\n    if ((abs((peek(V, 294) > 0 ? 1 : 0)) >= 0.00001)) {\n      t19 = (peek(V, 296) * 1.002);\n      t20 = peek(V, 297);\n      t21 = p4;\n      t22 = f_besj(V, M, mq, peek(V, 294), (peek(V, 293) * 0.3));\n      t23 = ((t22 * sin((peek(V, 294) * 0.8))) * pow((peek(V, 296) / peek(V, 292)), (-p6)));\n      t24 = f_besj(V, M, mq, peek(V, 294), (peek(V, 293) * 0.55));\n      t25 = (t24 * sin((peek(V, 294) * 0.2)));\n      t26 = f_besj(V, M, mq, peek(V, 294), (peek(V, 293) * 0.45));\n      t27 = f_mode_add(V, M, mq, t19, t20, t21, t23, t25, (t26 * sin((peek(V, 294) * 2))));\n    }\n    t28 = (peek(V, 291) + 1);\n    poke(V, t28, 291);\n    r = t28;\n  }\n  return r;\n}\n\nf_setup_material(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0; t49 = 0; t50 = 0; t51 = 0; t52 = 0; t53 = 0; t54 = 0; t55 = 0; t56 = 0; t57 = 0; t58 = 0; t59 = 0; t60 = 0; t61 = 0; t62 = 0; t63 = 0; t64 = 0; t65 = 0; t66 = 0; t67 = 0; t68 = 0; t69 = 0; t70 = 0; t71 = 0; t72 = 0; t73 = 0; t74 = 0; t75 = 0; t76 = 0; t77 = 0; t78 = 0; t79 = 0; t80 = 0; t81 = 0; t82 = 0; t83 = 0; t84 = 0; t85 = 0; t86 = 0; t87 = 0; t88 = 0; t89 = 0; t90 = 0; t91 = 0; t92 = 0; t93 = 0; t94 = 0; t95 = 0; t96 = 0; t97 = 0; t98 = 0; t99 = 0; t100 = 0; t101 = 0; t102 = 0; t103 = 0; t104 = 0; t105 = 0; t106 = 0; t107 = 0; t108 = 0; t109 = 0; t110 = 0; t111 = 0; t112 = 0; t113 = 0; t114 = 0; t115 = 0; t116 = 0; t117 = 0; t118 = 0; t119 = 0; t120 = 0; t121 = 0; t122 = 0; t123 = 0; t124 = 0; t125 = 0; t126 = 0; t127 = 0; t128 = 0; t129 = 0; t130 = 0; t131 = 0; t132 = 0; t133 = 0; t134 = 0; t135 = 0; t136 = 0; t137 = 0; t138 = 0; t139 = 0; t140 = 0; t141 = 0; t142 = 0; t143 = 0; t144 = 0; t145 = 0; t146 = 0; t147 = 0; t148 = 0; t149 = 0; t150 = 0; t151 = 0; t152 = 0; t153 = 0; t154 = 0; t155 = 0; t156 = 0; t157 = 0; t158 = 0; t159 = 0; t160 = 0; t161 = 0; t162 = 0; t163 = 0; t164 = 0; t165 = 0; t166 = 0; t167 = 0; t168 = 0; t169 = 0; t170 = 0; t171 = 0; t172 = 0; t173 = 0; t174 = 0; t175 = 0; t176 = 0; t177 = 0; t178 = 0; t179 = 0; t180 = 0; t181 = 0; t182 = 0; t183 = 0; t184 = 0; t185 = 0; t186 = 0; t187 = 0; t188 = 0; t189 = 0; t190 = 0; t191 = 0; t192 = 0; t193 = 0; t194 = 0; t195 = 0; t196 = 0; t197 = 0; t198 = 0; t199 = 0; t200 = 0; t201 = 0; t202 = 0; t203 = 0; t204 = 0; t205 = 0; t206 = 0; t207 = 0; t208 = 0; t209 = 0; t210 = 0; t211 = 0; t212 = 0; t213 = 0; t214 = 0; t215 = 0; t216 = 0; t217 = 0; t218 = 0; t219 = 0; t220 = 0; t221 = 0; t222 = 0; t223 = 0; t224 = 0;\n  r = 0;\n  poke(V, 0, 144);\n  poke(V, 0, 145);\n  poke(V, 0, 146);\n  poke(V, 0, 147);\n  poke(V, 4, 148);\n  poke(V, 0, 149);\n  poke(V, 0, 150);\n  poke(V, 0, 151);\n  poke(V, 0, 152);\n  poke(V, 0, 153);\n  poke(V, 0, 154);\n  poke(V, 0, 155);\n  poke(V, 0, 156);\n  poke(V, 0, 157);\n  poke(V, 0, 158);\n  poke(V, 0, 159);\n  poke(V, 0, 160);\n  poke(V, 0, 161);\n  poke(V, 0, 162);\n  poke(V, 0, 163);\n  poke(V, 1000, 164);\n  poke(V, 1, 165);\n  poke(V, 0, 166);\n  poke(V, 0, 167);\n  poke(V, 0, 168);\n  poke(V, 0, 169);\n  poke(V, 0, 170);\n  poke(V, 0, 171);\n  poke(V, 30, 172);\n  poke(V, 16000, 173);\n  poke(V, 0, 174);\n  poke(V, 20, 175);\n  poke(V, 20, 176);\n  poke(V, 20000, 177);\n  poke(V, 0, 178);\n  if ((abs((abs(peek(V, 134) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t1 = f_wire_add(V, M, mq, 3, 0.004, 1500, 7850, (200 * pow(10, 9)), 0.0015, 4, 48, peek(V, 137), 1, 0.95, 0.35);\n    t2 = f_wire_add(V, M, mq, 3.4, 0.004, 1500, 7850, (200 * pow(10, 9)), 0.0015, 4, 48, peek(V, 137), 1, 0.35, 0.95);\n    poke(V, 0, 234);\n    t3 = min(1048576, trunc(8));\n    for (t4 = 0; t4 < t3; t4 += 1) {\n      t5 = (0.055 + ((0.03 * peek(V, 234)) / 7));\n      poke(V, t5, 235);\n      t6 = ((22.373 / (((2 * 3.141592653589793) * peek(V, 235)) * peek(V, 235))) * sqrt(abs((((200 * pow(10, 9)) * pow(0.0025, 2)) / (16 * 7850)))));\n      poke(V, t6, 236);\n      t7 = f_mode_add(V, M, mq, peek(V, 236), 0.012, 0.5, 1, sin(((peek(V, 234) * 2.4) + 0.3)), cos(((peek(V, 234) * 1.7) + 0.5)));\n      t8 = f_mode_add(V, M, mq, (peek(V, 236) * 2.757), 0.012, 0.5, 0.6, sin(((peek(V, 234) * 1.3) + 1.1)), cos(((peek(V, 234) * 2.9) + 0.2)));\n      t9 = f_mode_add(V, M, mq, (peek(V, 236) * 5.404), 0.012, 0.5, 0.35, sin(((peek(V, 234) * 3.1) + 0.7)), cos(((peek(V, 234) * 0.9) + 1.3)));\n      t10 = (peek(V, 234) + 1);\n      poke(V, t10, 234);\n    }\n    t11 = f_t60e(V, M, mq, 200, 0.003, 1.2);\n    t12 = f_t60e(V, M, mq, 4000, 0.003, 1.2);\n    t13 = f_fdn_setup(V, M, mq, 0.04, t11, t12, 3, 1);\n    poke(V, 1, 151);\n    poke(V, 0.3, 150);\n    poke(V, 1, 149);\n    poke(V, 0.3, 153);\n    poke(V, 0.55, 157);\n    poke(V, 0.2, 156);\n    poke(V, 0.25, 155);\n    poke(V, 1, 163);\n    poke(V, 1, 162);\n    poke(V, 0.5, 161);\n    poke(V, 1, 159);\n    poke(V, 0.5, 158);\n    poke(V, 1500, 164);\n    poke(V, 1.2, 165);\n    poke(V, 9000, 174);\n    t14 = peek(M, trunc(peek(V, 111) + 0.00001));\n    poke(V, t14, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t15 = (((9 * pow(10, 9)) * pow(0.05, 3)) / (12 * (1 - pow(0.33, 2))));\n    poke(V, t15, 263);\n    t16 = pow((peek(V, 263) / (917 * 0.05)), 0.25);\n    poke(V, t16, 264);\n    poke(V, 70, 265);\n    t17 = (peek(V, 265) / ((2 * peek(V, 264)) * sqrt(abs(((2 * 3.141592653589793) * 250)))));\n    t18 = (peek(V, 265) / ((2 * peek(V, 264)) * sqrt(abs(((2 * 3.141592653589793) * 4000)))));\n    t19 = f_t60e(V, M, mq, 250, 0.001, 1.8);\n    t20 = f_t60e(V, M, mq, 4000, 0.001, 1.8);\n    t21 = f_chirp_add(V, M, mq, 250, t17, 4000, t18, t19, t20, 96, 1, 1, 0.15);\n    poke(V, 96, 265);\n    t22 = (peek(V, 265) / ((2 * peek(V, 264)) * sqrt(abs(((2 * 3.141592653589793) * 250)))));\n    t23 = (peek(V, 265) / ((2 * peek(V, 264)) * sqrt(abs(((2 * 3.141592653589793) * 4000)))));\n    t24 = f_t60e(V, M, mq, 250, 0.001, 1.8);\n    t25 = f_t60e(V, M, mq, 4000, 0.001, 1.8);\n    t26 = f_chirp_add(V, M, mq, 250, t22, 4000, t23, t24, t25, 96, 1, 0.15, 1);\n    t27 = f_t60e(V, M, mq, 200, 0.004, 2.5);\n    t28 = f_t60e(V, M, mq, 4000, 0.004, 2.5);\n    t29 = f_fdn_setup(V, M, mq, 0.25, t27, t28, 4, 1);\n    poke(V, 1, 151);\n    poke(V, 1, 149);\n    poke(V, 0.25, 153);\n    poke(V, 0.7, 157);\n    poke(V, 0.3, 155);\n    poke(V, 4500, 174);\n    poke(V, 9000, 177);\n    poke(V, 60, 172);\n    t30 = peek(M, trunc(peek(V, 111) + 1 + 0.00001));\n    poke(V, t30, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t31 = f_wire_add(V, M, mq, 25, 0.0025, 2000, 7850, (200 * pow(10, 9)), 0.0004, 15, 96, peek(V, 137), 1, 1, 0.2);\n    t32 = f_wire_add(V, M, mq, 31, 0.0025, 2000, 7850, (200 * pow(10, 9)), 0.0004, 15, 96, peek(V, 137), 1, 0.2, 1);\n    t33 = f_t60e(V, M, mq, 200, 0.002, 2);\n    t34 = f_t60e(V, M, mq, 4000, 0.002, 2);\n    t35 = f_fdn_setup(V, M, mq, 0.03, t33, t34, 2, 1);\n    poke(V, 1, 151);\n    poke(V, 0.5, 149);\n    poke(V, 0.15, 153);\n    poke(V, 0.85, 157);\n    poke(V, 0.15, 155);\n    poke(V, 9000, 174);\n    t36 = peek(M, trunc(peek(V, 111) + 2 + 0.00001));\n    poke(V, t36, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 3) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0.4, 266);\n    poke(V, 0.003, 267);\n    t37 = (((110 * pow(10, 9)) * pow(peek(V, 267), 3)) / (12 * (1 - pow(0.34, 2))));\n    poke(V, t37, 263);\n    t38 = (8600 * peek(V, 267));\n    poke(V, t38, 268);\n    t39 = (sqrt(abs((peek(V, 263) / peek(V, 268)))) / (((2 * 3.141592653589793) * peek(V, 266)) * peek(V, 266)));\n    poke(V, t39, 264);\n    poke(V, 0, 234);\n    t40 = min(1048576, trunc(12));\n    for (t41 = 0; t41 < t40; t41 += 1) {\n      t42 = ((abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 5.253 : ((abs((abs(peek(V, 234) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 9.084 : ((abs((abs(peek(V, 234) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 12.23 : ((abs((abs(peek(V, 234) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 20.52 : ((abs((abs(peek(V, 234) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 21.6 : ((abs((abs(peek(V, 234) - 5) < 0.00001 ? 1 : 0)) >= 0.00001) ? 33.06 : ((abs((abs(peek(V, 234) - 6) < 0.00001 ? 1 : 0)) >= 0.00001) ? 35.25 : ((abs((abs(peek(V, 234) - 7) < 0.00001 ? 1 : 0)) >= 0.00001) ? 38.55 : ((abs((abs(peek(V, 234) - 8) < 0.00001 ? 1 : 0)) >= 0.00001) ? 46.2 : ((abs((abs(peek(V, 234) - 9) < 0.00001 ? 1 : 0)) >= 0.00001) ? 52.91 : ((abs((abs(peek(V, 234) - 10) < 0.00001 ? 1 : 0)) >= 0.00001) ? 59.86 : 61)))))))))));\n      poke(V, t42, 269);\n      t43 = ((abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 2 : ((abs((abs(peek(V, 234) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0 : ((abs((abs(peek(V, 234) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 3 : ((abs((abs(peek(V, 234) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 1 : ((abs((abs(peek(V, 234) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 4 : ((abs((abs(peek(V, 234) - 5) < 0.00001 ? 1 : 0)) >= 0.00001) ? 5 : ((abs((abs(peek(V, 234) - 6) < 0.00001 ? 1 : 0)) >= 0.00001) ? 2 : ((abs((abs(peek(V, 234) - 7) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0 : ((abs((abs(peek(V, 234) - 8) < 0.00001 ? 1 : 0)) >= 0.00001) ? 6 : ((abs((abs(peek(V, 234) - 9) < 0.00001 ? 1 : 0)) >= 0.00001) ? 3 : ((abs((abs(peek(V, 234) - 10) < 0.00001 ? 1 : 0)) >= 0.00001) ? 1 : 7)))))))))));\n      poke(V, t43, 270);\n      t44 = f_mode_add(V, M, mq, (peek(V, 264) * peek(V, 269)), 0.0004, 40, (cos((peek(V, 270) * 1.1)) / sqrt(abs((1 + peek(V, 234))))), cos((peek(V, 270) * 0.4)), cos((peek(V, 270) * 2.1)));\n      if ((abs((peek(V, 270) > 0 ? 1 : 0)) >= 0.00001)) {\n        t45 = f_mode_add(V, M, mq, ((peek(V, 264) * peek(V, 269)) * 1.003), 0.0004, 40, (sin((peek(V, 270) * 1.1)) / sqrt(abs((1 + peek(V, 234))))), sin((peek(V, 270) * 0.4)), sin((peek(V, 270) * 2.1)));\n      }\n      t46 = (peek(V, 234) + 1);\n      poke(V, t46, 234);\n    }\n    t47 = f_plate_density(V, M, mq, ((3.141592653589793 * peek(V, 266)) * peek(V, 266)), peek(V, 268), peek(V, 263));\n    t48 = f_t60e(V, M, mq, 200, 0.0004, 40);\n    t49 = f_t60e(V, M, mq, 4000, 0.0004, 40);\n    t50 = f_fdn_setup(V, M, mq, t47, t48, t49, 4, 1);\n    poke(V, 1, 150);\n    poke(V, 1, 149);\n    poke(V, 0.2, 152);\n    poke(V, 0.3, 156);\n    poke(V, 0.7, 155);\n    poke(V, 1, 170);\n    poke(V, 0.3, 171);\n    t51 = peek(M, trunc(peek(V, 111) + 3 + 0.00001));\n    poke(V, t51, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 4) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t52 = f_tube_add(V, M, mq, 1.5, 0.026, 2, 1, 1, 1, 0.25);\n    t53 = f_tube_add(V, M, mq, 1.62, 0.026, 2, 1, 1, 0.25, 1);\n    t54 = f_ring_modes(V, M, mq, 0.03, 0.0035, (3 * pow(10, 9)), 1400, 0.4, 0.03, 0.5, 5, 0.5);\n    poke(V, 1, 151);\n    poke(V, 1, 150);\n    poke(V, 0.8, 157);\n    poke(V, 0.2, 156);\n    t55 = peek(M, trunc(peek(V, 111) + 4 + 0.00001));\n    poke(V, t55, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 5) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t56 = (((70 * pow(10, 9)) * pow(0.005, 3)) / (12 * (1 - pow(0.22, 2))));\n    poke(V, t56, 263);\n    t57 = (2500 * 0.005);\n    poke(V, t57, 268);\n    t58 = f_plate_modes(V, M, mq, 0.8, 0.6, peek(V, 268), peek(V, 263), peek(V, 263), peek(V, 263), 0.0008, 6, 32, 0.3);\n    t59 = f_plate_density(V, M, mq, 0.48, peek(V, 268), peek(V, 263));\n    t60 = f_t60e(V, M, mq, 200, 0.0008, 6);\n    t61 = f_t60e(V, M, mq, 4000, 0.0008, 6);\n    t62 = f_fdn_setup(V, M, mq, t59, t60, t61, 4.5, 1);\n    poke(V, 1, 150);\n    poke(V, 1, 149);\n    poke(V, 0.4, 156);\n    poke(V, 0.6, 155);\n    poke(V, 120, 172);\n    t63 = peek(M, trunc(peek(V, 111) + 5 + 0.00001));\n    poke(V, t63, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 6) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t64 = (((55 * pow(10, 9)) * pow(0.02, 3)) / (12 * (1 - pow(0.26, 2))));\n    poke(V, t64, 263);\n    t65 = (2700 * 0.02);\n    poke(V, t65, 268);\n    t66 = f_plate_modes(V, M, mq, 1, 0.6, peek(V, 268), peek(V, 263), peek(V, 263), peek(V, 263), 0.003, 2.5, 32, 0.3);\n    t67 = f_plate_density(V, M, mq, 0.6, peek(V, 268), peek(V, 263));\n    t68 = f_t60e(V, M, mq, 200, 0.003, 2.5);\n    t69 = f_t60e(V, M, mq, 4000, 0.003, 2.5);\n    t70 = f_fdn_setup(V, M, mq, t67, t68, t69, 3, 1);\n    poke(V, 1, 150);\n    poke(V, 1, 149);\n    poke(V, 0.65, 156);\n    poke(V, 0.35, 155);\n    t71 = peek(M, trunc(peek(V, 111) + 6 + 0.00001));\n    poke(V, t71, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 7) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t72 = (((207 * pow(10, 9)) * pow(0.0008, 3)) / (12 * (1 - pow(0.29, 2))));\n    poke(V, t72, 263);\n    t73 = (7850 * 0.0008);\n    poke(V, t73, 268);\n    poke(V, 340, 147);\n    t74 = f_plate_modes(V, M, mq, 1.1, 0.8, peek(V, 268), peek(V, 263), peek(V, 263), peek(V, 263), 0.003, 2.5, 16, 0.4);\n    poke(V, 0, 147);\n    t75 = f_plate_density(V, M, mq, 0.88, peek(V, 268), peek(V, 263));\n    t76 = f_t60e(V, M, mq, 200, 0.003, 2.5);\n    t77 = f_t60e(V, M, mq, 4000, 0.003, 2.5);\n    t78 = f_fdn_setup(V, M, mq, t75, t76, t77, 4, 1);\n    poke(V, 340, 175);\n    poke(V, 1, 150);\n    poke(V, 1, 149);\n    poke(V, 0.25, 156);\n    poke(V, 0.75, 155);\n    poke(V, 0.4, 163);\n    poke(V, 1, 161);\n    poke(V, 0.6, 158);\n    poke(V, 2500, 164);\n    poke(V, 4, 165);\n    t79 = peek(M, trunc(peek(V, 111) + 7 + 0.00001));\n    poke(V, t79, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 8) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t80 = f_membrane_modes(V, M, mq, 0.2, 1500, 1.08, 0.06, 0.8, 20, 0.5, 0.2);\n    t81 = f_fdn_setup(V, M, mq, 0.02, 0.25, 0.05, 1.5, 1);\n    poke(V, 1, 150);\n    poke(V, 1, 149);\n    poke(V, 0.8, 156);\n    poke(V, 0.2, 155);\n    poke(V, 0.5, 171);\n    poke(V, 6000, 177);\n    t82 = peek(M, trunc(peek(V, 111) + 8 + 0.00001));\n    poke(V, t82, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 9) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0.0095, 266);\n    t83 = ((3.141592653589793 * peek(V, 266)) * peek(V, 266));\n    poke(V, t83, 303);\n    t84 = (0.08 + (1.46 * peek(V, 266)));\n    poke(V, t84, 235);\n    t85 = f_mode_add(V, M, mq, ((peek(V, 102) / (2 * 3.141592653589793)) * sqrt(abs((peek(V, 303) / (0.00075 * peek(V, 235)))))), (1 / 35), 3, 1, 1, 1);\n    t86 = f_mode_add(V, M, mq, (peek(V, 102) / (2 * 0.2)), (1 / 60), 2, 0.25, 0.7, (-0.4));\n    t87 = f_mode_add(V, M, mq, ((2 * peek(V, 102)) / (2 * 0.2)), (1 / 60), 2, 0.15, (-0.3), 0.8);\n    t88 = f_mode_add(V, M, mq, ((1.8412 * peek(V, 102)) / ((2 * 3.141592653589793) * 0.037)), (1 / 80), 2, 0.15, 0.6, 0.5);\n    t89 = f_ring_modes(V, M, mq, 0.037, 0.004, (70 * pow(10, 9)), 2500, 0.22, 0.0008, 3, 6, 0.5);\n    t90 = f_t60e(V, M, mq, 200, 0.0008, 2);\n    t91 = f_t60e(V, M, mq, 4000, 0.0008, 2);\n    t92 = f_fdn_setup(V, M, mq, 0.006, t90, t91, 3, 1);\n    poke(V, 1, 150);\n    poke(V, 1, 149);\n    poke(V, 0.85, 156);\n    poke(V, 0.15, 155);\n    t93 = peek(M, trunc(peek(V, 111) + 9 + 0.00001));\n    poke(V, t93, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 10) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0, 234);\n    t94 = min(1048576, trunc(24));\n    for (t95 = 0; t95 < t94; t95 += 1) {\n      t96 = (36 + peek(V, 234));\n      poke(V, t96, 304);\n      t97 = (440 * pow(2, ((peek(V, 304) - 69) / 12)));\n      poke(V, t97, 305);\n      t98 = min(1.9, (0.62 * pow(2, (((60 - peek(V, 304)) * 0.85) / 12))));\n      poke(V, t98, 235);\n      t99 = ((abs((peek(V, 304) < 48 ? 1 : 0)) >= 0.00001) ? 0.0012 : 0.001);\n      poke(V, t99, 306);\n      t100 = ((((pow(3.141592653589793, 3) * 200) * pow(10, 9)) * pow(peek(V, 306), 4)) / (((64 * 800) * peek(V, 235)) * peek(V, 235)));\n      poke(V, t100, 307);\n      t101 = f_string_add(V, M, mq, (peek(V, 305) / sqrt(abs((1 + peek(V, 307))))), peek(V, 307), 0.00012, 18, 4, 1, 1, (0.5 + (0.45 * sin((peek(V, 234) * 2.4)))), (0.5 - (0.45 * sin((peek(V, 234) * 2.4)))));\n      t102 = (peek(V, 234) + 1);\n      poke(V, t102, 234);\n    }\n    t103 = (((11 * pow(10, 9)) * pow(0.009, 3)) / (12 * (1 - pow(0.3, 2))));\n    poke(V, t103, 263);\n    t104 = (440 * 0.009);\n    poke(V, t104, 268);\n    t105 = f_plate_density(V, M, mq, 1.8, peek(V, 268), peek(V, 263));\n    t106 = f_t60e(V, M, mq, 200, 0.012, 1.2);\n    t107 = f_t60e(V, M, mq, 4000, 0.012, 1.2);\n    t108 = f_fdn_setup(V, M, mq, t105, t106, t107, 3, 1);\n    poke(V, 1, 151);\n    poke(V, 0.5, 149);\n    poke(V, 0.35, 153);\n    poke(V, 0.75, 157);\n    poke(V, 0.25, 155);\n    t109 = peek(M, trunc(peek(V, 111) + 10 + 0.00001));\n    poke(V, t109, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 11) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0, 234);\n    t110 = min(1048576, trunc(6));\n    for (t111 = 0; t111 < t110; t111 += 1) {\n      t112 = ((abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 40 : ((abs((abs(peek(V, 234) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 45 : ((abs((abs(peek(V, 234) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 50 : ((abs((abs(peek(V, 234) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 55 : ((abs((abs(peek(V, 234) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 59 : 64)))));\n      poke(V, t112, 304);\n      t113 = ((abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.00046 : ((abs((abs(peek(V, 234) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.00043 : ((abs((abs(peek(V, 234) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.0004 : ((abs((abs(peek(V, 234) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.00043 : ((abs((abs(peek(V, 234) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.00033 : 0.00025)))));\n      poke(V, t113, 306);\n      t114 = (440 * pow(2, ((peek(V, 304) - 69) / 12)));\n      poke(V, t114, 305);\n      t115 = ((((pow(3.141592653589793, 3) * 200) * pow(10, 9)) * pow(peek(V, 306), 4)) / (((64 * 110) * 0.648) * 0.648));\n      poke(V, t115, 307);\n      t116 = f_string_add(V, M, mq, (peek(V, 305) / sqrt(abs((1 + peek(V, 307))))), peek(V, 307), 0.0003, 6, 3, 1, 1, (0.5 + ((0.4 * (peek(V, 234) - 2.5)) / 2.5)), (0.5 - ((0.4 * (peek(V, 234) - 2.5)) / 2.5)));\n      t117 = (peek(V, 234) + 1);\n      poke(V, t117, 234);\n    }\n    poke(V, 0, 234);\n    t118 = min(1048576, trunc(12));\n    for (t119 = 0; t119 < t118; t119 += 1) {\n      t120 = ((abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 98 : ((abs((abs(peek(V, 234) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 204 : ((abs((abs(peek(V, 234) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 226 : ((abs((abs(peek(V, 234) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 381 : ((abs((abs(peek(V, 234) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 437 : ((abs((abs(peek(V, 234) - 5) < 0.00001 ? 1 : 0)) >= 0.00001) ? 552 : ((abs((abs(peek(V, 234) - 6) < 0.00001 ? 1 : 0)) >= 0.00001) ? 650 : ((abs((abs(peek(V, 234) - 7) < 0.00001 ? 1 : 0)) >= 0.00001) ? 780 : ((abs((abs(peek(V, 234) - 8) < 0.00001 ? 1 : 0)) >= 0.00001) ? 920 : ((abs((abs(peek(V, 234) - 9) < 0.00001 ? 1 : 0)) >= 0.00001) ? 1100 : ((abs((abs(peek(V, 234) - 10) < 0.00001 ? 1 : 0)) >= 0.00001) ? 1450 : 2000)))))))))));\n      poke(V, t120, 236);\n      t121 = ((abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 20 : ((abs((abs(peek(V, 234) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 30 : ((abs((abs(peek(V, 234) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 25 : ((abs((abs(peek(V, 234) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 30 : ((abs((abs(peek(V, 234) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 35 : ((abs((abs(peek(V, 234) - 5) < 0.00001 ? 1 : 0)) >= 0.00001) ? 35 : ((abs((abs(peek(V, 234) - 6) < 0.00001 ? 1 : 0)) >= 0.00001) ? 40 : ((abs((abs(peek(V, 234) - 7) < 0.00001 ? 1 : 0)) >= 0.00001) ? 40 : ((abs((abs(peek(V, 234) - 8) < 0.00001 ? 1 : 0)) >= 0.00001) ? 40 : ((abs((abs(peek(V, 234) - 9) < 0.00001 ? 1 : 0)) >= 0.00001) ? 45 : ((abs((abs(peek(V, 234) - 10) < 0.00001 ? 1 : 0)) >= 0.00001) ? 40 : 35)))))))))));\n      poke(V, t121, 264);\n      t122 = f_mode_add(V, M, mq, peek(V, 236), (1 / peek(V, 264)), 1, (1 / sqrt(abs((1 + peek(V, 234))))), sin(((peek(V, 234) * 2.1) + 0.4)), cos(((peek(V, 234) * 1.3) + 0.9)));\n      t123 = (peek(V, 234) + 1);\n      poke(V, t123, 234);\n    }\n    t124 = f_fdn_setup(V, M, mq, 0.04, 0.5, 0.15, 2, 1);\n    poke(V, 1, 151);\n    poke(V, 0.4, 150);\n    poke(V, 0.3, 149);\n    poke(V, 0.6, 154);\n    poke(V, 0.1, 153);\n    poke(V, 0.45, 157);\n    poke(V, 0.45, 156);\n    poke(V, 0.1, 155);\n    t125 = peek(M, trunc(peek(V, 111) + 11 + 0.00001));\n    poke(V, t125, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 12) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0, 234);\n    t126 = min(1048576, trunc(4));\n    for (t127 = 0; t127 < t126; t127 += 1) {\n      t128 = ((abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 55 : ((abs((abs(peek(V, 234) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 62 : ((abs((abs(peek(V, 234) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 69 : 76)));\n      poke(V, t128, 304);\n      t129 = (440 * pow(2, ((peek(V, 304) - 69) / 12)));\n      poke(V, t129, 305);\n      t130 = ((abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.00018 : ((abs((abs(peek(V, 234) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.00011 : ((abs((abs(peek(V, 234) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.00007 : 0.000055)));\n      poke(V, t130, 307);\n      t131 = f_string_add(V, M, mq, (peek(V, 305) / sqrt(abs((1 + peek(V, 307))))), peek(V, 307), 0.0015, 3, 3, 1, 1, (0.5 + ((0.35 * (peek(V, 234) - 1.5)) / 1.5)), (0.5 - ((0.35 * (peek(V, 234) - 1.5)) / 1.5)));\n      t132 = (peek(V, 234) + 1);\n      poke(V, t132, 234);\n    }\n    poke(V, 0, 234);\n    t133 = min(1048576, trunc(12));\n    for (t134 = 0; t134 < t133; t134 += 1) {\n      t135 = ((abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 275 : ((abs((abs(peek(V, 234) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 405 : ((abs((abs(peek(V, 234) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 460 : ((abs((abs(peek(V, 234) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 550 : ((abs((abs(peek(V, 234) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 700 : ((abs((abs(peek(V, 234) - 5) < 0.00001 ? 1 : 0)) >= 0.00001) ? 850 : ((abs((abs(peek(V, 234) - 6) < 0.00001 ? 1 : 0)) >= 0.00001) ? 1000 : ((abs((abs(peek(V, 234) - 7) < 0.00001 ? 1 : 0)) >= 0.00001) ? 1300 : ((abs((abs(peek(V, 234) - 8) < 0.00001 ? 1 : 0)) >= 0.00001) ? 2100 : ((abs((abs(peek(V, 234) - 9) < 0.00001 ? 1 : 0)) >= 0.00001) ? 2450 : ((abs((abs(peek(V, 234) - 10) < 0.00001 ? 1 : 0)) >= 0.00001) ? 2800 : 3300)))))))))));\n      poke(V, t135, 236);\n      t136 = ((abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 18 : ((abs((abs(peek(V, 234) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 25 : ((abs((abs(peek(V, 234) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 30 : ((abs((abs(peek(V, 234) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 30 : ((abs((abs(peek(V, 234) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 30 : ((abs((abs(peek(V, 234) - 5) < 0.00001 ? 1 : 0)) >= 0.00001) ? 30 : ((abs((abs(peek(V, 234) - 6) < 0.00001 ? 1 : 0)) >= 0.00001) ? 35 : ((abs((abs(peek(V, 234) - 7) < 0.00001 ? 1 : 0)) >= 0.00001) ? 35 : ((abs((abs(peek(V, 234) - 8) < 0.00001 ? 1 : 0)) >= 0.00001) ? 20 : ((abs((abs(peek(V, 234) - 9) < 0.00001 ? 1 : 0)) >= 0.00001) ? 18 : ((abs((abs(peek(V, 234) - 10) < 0.00001 ? 1 : 0)) >= 0.00001) ? 18 : 20)))))))))));\n      poke(V, t136, 264);\n      t137 = f_mode_add(V, M, mq, peek(V, 236), (1 / peek(V, 264)), 1, ((abs((peek(V, 234) >= 8 ? 1 : 0)) >= 0.00001) ? 0.7 : (1 / sqrt(abs((1 + (0.5 * peek(V, 234))))))), sin(((peek(V, 234) * 2.1) + 0.4)), cos(((peek(V, 234) * 1.3) + 0.9)));\n      t138 = (peek(V, 234) + 1);\n      poke(V, t138, 234);\n    }\n    t139 = f_fdn_setup(V, M, mq, 0.025, 0.4, 0.1, 2, 1);\n    poke(V, 1, 151);\n    poke(V, 0.3, 150);\n    poke(V, 0.2, 149);\n    poke(V, 0.8, 154);\n    poke(V, 0.1, 153);\n    poke(V, 0.25, 157);\n    poke(V, 0.65, 156);\n    poke(V, 0.1, 155);\n    t140 = peek(M, trunc(peek(V, 111) + 12 + 0.00001));\n    poke(V, t140, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 13) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0, 234);\n    t141 = min(1048576, trunc(9));\n    for (t142 = 0; t142 < t141; t142 += 1) {\n      t143 = ((abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 50 : ((abs((abs(peek(V, 234) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 57 : ((abs((abs(peek(V, 234) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 58 : ((abs((abs(peek(V, 234) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 60 : ((abs((abs(peek(V, 234) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 62 : ((abs((abs(peek(V, 234) - 5) < 0.00001 ? 1 : 0)) >= 0.00001) ? 64 : ((abs((abs(peek(V, 234) - 6) < 0.00001 ? 1 : 0)) >= 0.00001) ? 65 : ((abs((abs(peek(V, 234) - 7) < 0.00001 ? 1 : 0)) >= 0.00001) ? 67 : 69))))))));\n      poke(V, t143, 304);\n      t144 = (440 * pow(2, ((peek(V, 304) - 69) / 12)));\n      poke(V, t144, 305);\n      t145 = f_mode_add(V, M, mq, peek(V, 305), 0.0022, 8, 1, cos((peek(V, 234) * 0.7)), sin(((peek(V, 234) * 0.7) + 0.5)));\n      t146 = f_mode_add(V, M, mq, (2 * peek(V, 305)), 0.0028, 8, 0.55, cos(((peek(V, 234) * 0.7) + 0.3)), sin(((peek(V, 234) * 0.7) + 0.9)));\n      t147 = f_mode_add(V, M, mq, (3 * peek(V, 305)), 0.0035, 8, 0.35, cos(((peek(V, 234) * 0.7) + 0.6)), sin(((peek(V, 234) * 0.7) + 1.3)));\n      t148 = (peek(V, 234) + 1);\n      poke(V, t148, 234);\n    }\n    t149 = f_mode_add(V, M, mq, 85, (1 / 12), 2, 0.8, 0.8, 0.8);\n    t150 = (((207 * pow(10, 9)) * pow(0.0012, 3)) / (12 * (1 - pow(0.29, 2))));\n    poke(V, t150, 263);\n    t151 = (7850 * 0.0012);\n    poke(V, t151, 268);\n    t152 = f_plate_density(V, M, mq, 0.44, peek(V, 268), peek(V, 263));\n    t153 = f_t60e(V, M, mq, 200, 0.003, 3);\n    t154 = f_t60e(V, M, mq, 4000, 0.003, 3);\n    t155 = f_fdn_setup(V, M, mq, t152, t153, t154, 3, 1);\n    poke(V, 1, 150);\n    poke(V, 1, 149);\n    poke(V, 0.75, 156);\n    poke(V, 0.25, 155);\n    poke(V, 0.3, 170);\n    t156 = peek(M, trunc(peek(V, 111) + 13 + 0.00001));\n    poke(V, t156, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 14) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t157 = f_tube_add(V, M, mq, 0.1, 0.022, 2, 4, 1, 1, 0.3);\n    t158 = f_tube_add(V, M, mq, 0.104, 0.0225, 2, 4, 1, 0.3, 1);\n    t159 = f_ring_modes(V, M, mq, 0.0225, 0.0015, (3 * pow(10, 9)), 700, 0.3, 0.06, 0.3, 5, 0.6);\n    poke(V, 1, 151);\n    poke(V, 1, 150);\n    poke(V, 0.75, 157);\n    poke(V, 0.25, 156);\n    t160 = peek(M, trunc(peek(V, 111) + 14 + 0.00001));\n    poke(V, t160, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 15) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t161 = (((69 * pow(10, 9)) * pow(0.000016, 3)) / (12 * (1 - pow(0.33, 2))));\n    poke(V, t161, 263);\n    t162 = (2700 * 0.000016);\n    poke(V, t162, 268);\n    t163 = f_plate_density(V, M, mq, 0.135, peek(V, 268), peek(V, 263));\n    t164 = f_fdn_setup(V, M, mq, t163, 0.35, 0.12, 5, 1);\n    poke(V, 0, 234);\n    t165 = min(1048576, trunc(12));\n    for (t166 = 0; t166 < t165; t166 += 1) {\n      t167 = f_mode_add(V, M, mq, (1500 * pow(1.19, peek(V, 234))), 0.02, 0.2, 0.6, sin(((peek(V, 234) * 2.3) + 0.2)), cos(((peek(V, 234) * 1.9) + 0.7)));\n      t168 = (peek(V, 234) + 1);\n      poke(V, t168, 234);\n    }\n    poke(V, 1, 149);\n    poke(V, 0.5, 150);\n    poke(V, 0.75, 155);\n    poke(V, 0.25, 156);\n    poke(V, 1, 169);\n    poke(V, 1, 168);\n    poke(V, 0.5, 167);\n    poke(V, 0.3, 166);\n    poke(V, 0.3, 163);\n    poke(V, 1, 161);\n    poke(V, 0.5, 158);\n    poke(V, 3000, 164);\n    poke(V, 200, 172);\n    poke(V, 250, 176);\n    t169 = peek(M, trunc(peek(V, 111) + 15 + 0.00001));\n    poke(V, t169, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 16) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t170 = f_membrane_modes(V, M, mq, 0.15, 15, 0.011, 0.12, 0.4, 20, 0.3, 0.3);\n    t171 = f_fdn_setup(V, M, mq, 0.03, 0.2, 0.08, 2, 1);\n    poke(V, 1, 150);\n    poke(V, 0.6, 149);\n    poke(V, 0.7, 156);\n    poke(V, 0.3, 155);\n    poke(V, 1, 171);\n    poke(V, 1, 163);\n    poke(V, 1, 160);\n    poke(V, 0.8, 158);\n    poke(V, 400, 164);\n    poke(V, 0.35, 165);\n    t172 = peek(M, trunc(peek(V, 111) + 16 + 0.00001));\n    poke(V, t172, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 17) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0.0005, 267);\n    t173 = (((207 * pow(10, 9)) * pow(peek(V, 267), 3)) / (12 * (1 - pow(0.3, 2))));\n    poke(V, t173, 308);\n    t174 = ((((207 * pow(10, 9)) * peek(V, 267)) * pow(0.018, 2)) / 8);\n    poke(V, t174, 309);\n    t175 = (7850 * peek(V, 267));\n    poke(V, t175, 268);\n    t176 = f_plate_modes(V, M, mq, 0.9, 0.8, peek(V, 268), peek(V, 309), peek(V, 308), peek(V, 308), 0.004, 2.5, 28, 0.2);\n    t177 = (((0.5 * 5.8) * sqrt(abs(peek(V, 268)))) / pow((peek(V, 309) * peek(V, 308)), 0.25));\n    t178 = f_t60e(V, M, mq, 200, 0.004, 2.5);\n    t179 = f_t60e(V, M, mq, 4000, 0.004, 2.5);\n    t180 = f_fdn_setup(V, M, mq, t177, t178, t179, 3, 1.6);\n    poke(V, 1, 150);\n    poke(V, 1, 149);\n    poke(V, 0.35, 156);\n    poke(V, 0.65, 155);\n    poke(V, 1, 163);\n    poke(V, 1, 161);\n    poke(V, 0.5, 160);\n    poke(V, 0.7, 158);\n    poke(V, 1800, 164);\n    poke(V, 1.4, 165);\n    t181 = peek(M, trunc(peek(V, 111) + 17 + 0.00001));\n    poke(V, t181, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 18) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0.286, 266);\n    poke(V, 0.851, 267);\n    poke(V, 0, 234);\n    t182 = min(1048576, trunc(40));\n    for (t183 = 0; t183 < t182; t183 += 1) {\n      t184 = eel_mod(peek(V, 234), 5);\n      poke(V, t184, 310);\n      t185 = floor((peek(V, 234) / 5));\n      poke(V, t185, 270);\n      t186 = ((abs((abs(peek(V, 270) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0 : ((abs((abs(peek(V, 270) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 1.8412 : ((abs((abs(peek(V, 270) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 3.0542 : ((abs((abs(peek(V, 270) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 3.8317 : ((abs((abs(peek(V, 270) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 4.2012 : ((abs((abs(peek(V, 270) - 5) < 0.00001 ? 1 : 0)) >= 0.00001) ? 5.3176 : ((abs((abs(peek(V, 270) - 6) < 0.00001 ? 1 : 0)) >= 0.00001) ? 5.3314 : 6.4156)))))));\n      poke(V, t186, 311);\n      t187 = ((0.5 * peek(V, 102)) * sqrt(abs((pow((peek(V, 310) / peek(V, 267)), 2) + pow((peek(V, 311) / (3.141592653589793 * peek(V, 266))), 2)))));\n      poke(V, t187, 236);\n      if ((abs((((abs((peek(V, 236) > 0 ? 1 : 0)) >= 0.00001) && (abs((peek(V, 236) < 900 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n        t188 = f_mode_add(V, M, mq, peek(V, 236), (1 / 60), 3, (0.8 / sqrt(abs((1 + (0.3 * peek(V, 234)))))), cos(((peek(V, 310) * 1.3) + (peek(V, 270) * 0.7))), cos(((peek(V, 310) * 0.4) + (peek(V, 270) * 2.2))));\n      }\n      t189 = (peek(V, 234) + 1);\n      poke(V, t189, 234);\n    }\n    t190 = (((207 * pow(10, 9)) * pow(0.0024, 3)) / (12 * (1 - pow(0.29, 2))));\n    poke(V, t190, 263);\n    t191 = (7850 * 0.0012);\n    poke(V, t191, 268);\n    t192 = (sqrt(abs((peek(V, 263) / peek(V, 268)))) / (((2 * 3.141592653589793) * peek(V, 266)) * peek(V, 266)));\n    poke(V, t192, 264);\n    poke(V, 0, 234);\n    t193 = min(1048576, trunc(8));\n    for (t194 = 0; t194 < t193; t194 += 1) {\n      t195 = ((abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 10.216 : ((abs((abs(peek(V, 234) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 21.26 : ((abs((abs(peek(V, 234) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 34.88 : ((abs((abs(peek(V, 234) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 39.77 : ((abs((abs(peek(V, 234) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 51.04 : ((abs((abs(peek(V, 234) - 5) < 0.00001 ? 1 : 0)) >= 0.00001) ? 60.83 : ((abs((abs(peek(V, 234) - 6) < 0.00001 ? 1 : 0)) >= 0.00001) ? 69.67 : 84.58)))))));\n      poke(V, t195, 269);\n      t196 = f_mode_add(V, M, mq, (peek(V, 264) * peek(V, 269)), 0.002, 3, (0.6 / sqrt(abs((1 + peek(V, 234))))), sin(((peek(V, 234) * 1.7) + 0.3)), cos(((peek(V, 234) * 1.1) + 0.2)));\n      t197 = f_mode_add(V, M, mq, ((peek(V, 264) * peek(V, 269)) * 0.98), 0.002, 3, (0.6 / sqrt(abs((1 + peek(V, 234))))), cos(((peek(V, 234) * 2.3) + 0.1)), sin(((peek(V, 234) * 0.8) + 0.6)));\n      t198 = (peek(V, 234) + 1);\n      poke(V, t198, 234);\n    }\n    t199 = (((207 * pow(10, 9)) * pow(0.0012, 3)) / (12 * (1 - pow(0.29, 2))));\n    poke(V, t199, 263);\n    t200 = f_plate_density(V, M, mq, (((2 * 3.141592653589793) * peek(V, 266)) * peek(V, 267)), peek(V, 268), peek(V, 263));\n    t201 = f_t60e(V, M, mq, 200, 0.0015, 4);\n    t202 = f_t60e(V, M, mq, 4000, 0.0015, 4);\n    t203 = f_fdn_setup(V, M, mq, t200, t201, t202, 3, 1);\n    poke(V, 120, 175);\n    poke(V, 1, 150);\n    poke(V, 1, 149);\n    poke(V, 0.55, 156);\n    poke(V, 0.45, 155);\n    poke(V, 0.3, 170);\n    t204 = peek(M, trunc(peek(V, 111) + 18 + 0.00001));\n    poke(V, t204, 178);\n  }\n  if ((abs((abs(peek(V, 134) - 19) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0.36, 235);\n    poke(V, 0.0115, 266);\n    poke(V, 0.0065, 267);\n    t205 = (((22.373 / (((2 * 3.141592653589793) * peek(V, 235)) * peek(V, 235))) * sqrt(abs(((18 * pow(10, 9)) / 1900)))) * sqrt(abs((((peek(V, 266) * peek(V, 266)) + (peek(V, 267) * peek(V, 267))) / 4))));\n    poke(V, t205, 236);\n    poke(V, 0, 234);\n    t206 = min(1048576, trunc(6));\n    for (t207 = 0; t207 < t206; t207 += 1) {\n      t208 = ((abs((abs(peek(V, 234) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.60938 : ((abs((abs(peek(V, 234) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 1.96688 : ((abs((abs(peek(V, 234) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 4.18833 : ((abs((abs(peek(V, 234) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 7.28482 : ((abs((abs(peek(V, 234) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 11.2601 : 16.116)))));\n      poke(V, t208, 264);\n      t209 = f_mode_add(V, M, mq, (peek(V, 236) * peek(V, 264)), 0.02, 2.5, (1 / sqrt(abs((1 + peek(V, 234))))), sin(((peek(V, 234) * 1.9) + 0.4)), cos(((peek(V, 234) * 1.3) + 0.2)));\n      t210 = f_mode_add(V, M, mq, ((peek(V, 236) * peek(V, 264)) * 1.28), 0.02, 2.5, (0.8 / sqrt(abs((1 + peek(V, 234))))), cos(((peek(V, 234) * 2.2) + 0.7)), sin(((peek(V, 234) * 0.9) + 0.5)));\n      t211 = (peek(V, 234) + 1);\n      poke(V, t211, 234);\n    }\n    t212 = (sqrt(abs(((18 * pow(10, 9)) / ((2 * 1.3) * 1900)))) / (2 * peek(V, 235)));\n    poke(V, t212, 264);\n    t213 = f_mode_add(V, M, mq, (peek(V, 264) * 0.32034), 0.02, 2.5, 0.35, 0.6, (-0.5));\n    t214 = f_mode_add(V, M, mq, (peek(V, 264) * 1.10109), 0.02, 2.5, 0.25, (-0.4), 0.7);\n    t215 = (sqrt(abs(((18 * pow(10, 9)) / 1900))) / (2 * peek(V, 235)));\n    poke(V, t215, 264);\n    t216 = f_mode_add(V, M, mq, (peek(V, 264) * 0.61938), 0.02, 2.5, 0.25, 0.5, 0.5);\n    t217 = f_mode_add(V, M, mq, (peek(V, 264) * 1.37255), 0.02, 2.5, 0.18, (-0.5), 0.4);\n    t218 = f_tube_add(V, M, mq, 0.26, 0.0065, 0, 1.6, 1, 0.7, 0.7);\n    t219 = (((18 * pow(10, 9)) * pow(0.005, 3)) / (12 * (1 - pow(0.3, 2))));\n    poke(V, t219, 263);\n    t220 = f_plate_density(V, M, mq, (((2 * 3.141592653589793) * 0.009) * peek(V, 235)), (1900 * 0.005), peek(V, 263));\n    t221 = f_t60e(V, M, mq, 200, 0.02, 2.5);\n    t222 = f_t60e(V, M, mq, 4000, 0.02, 2.5);\n    t223 = f_fdn_setup(V, M, mq, t220, t221, t222, 2, 1);\n    poke(V, 1, 150);\n    poke(V, 1, 151);\n    poke(V, 1, 149);\n    poke(V, 0.65, 156);\n    poke(V, 0.2, 157);\n    poke(V, 0.15, 155);\n    poke(V, 1, 163);\n    poke(V, 1, 160);\n    poke(V, 0.7, 158);\n    poke(V, 1200, 164);\n    poke(V, 0.7, 165);\n    poke(V, 60, 172);\n    t224 = peek(M, trunc(peek(V, 111) + 19 + 0.00001));\n    poke(V, t224, 178);\n    r = t224;\n  }\n  else {\n    r = 0;\n  }\n  return r;\n}\n\nf_engine_norms(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0;\n  r = 0;\n  poke(V, 0, 329);\n  t1 = peek(V, 88);\n  poke(V, t1, 330);\n  t2 = min(1048576, trunc(peek(V, 144)));\n  for (t3 = 0; t3 < t2; t3 += 1) {\n    t4 = ((((peek(M, trunc(peek(V, 330) + 14 + 0.00001)) * peek(M, trunc(peek(V, 330) + 14 + 0.00001))) * 0.5) * ((peek(M, trunc(peek(V, 330) + 15 + 0.00001)) * peek(M, trunc(peek(V, 330) + 15 + 0.00001))) + (peek(M, trunc(peek(V, 330) + 16 + 0.00001)) * peek(M, trunc(peek(V, 330) + 16 + 0.00001))))) * peek(M, trunc(peek(V, 330) + 17 + 0.00001)));\n    t5 = (peek(V, 329) + t4);\n    poke(V, t5, 329);\n    t6 = peek(V, 87);\n    t7 = (peek(V, 330) + t6);\n    poke(V, t7, 330);\n  }\n  t8 = ((abs((peek(V, 329) > 0 ? 1 : 0)) >= 0.00001) ? (1 / sqrt(abs(peek(V, 329)))) : 0);\n  poke(V, t8, 331);\n  poke(V, 0, 329);\n  t9 = peek(V, 91);\n  poke(V, t9, 330);\n  t10 = min(1048576, trunc(peek(V, 145)));\n  for (t11 = 0; t11 < t10; t11 += 1) {\n    t12 = ((0.5 * ((peek(M, trunc(peek(V, 330) + 7 + 0.00001)) * peek(M, trunc(peek(V, 330) + 7 + 0.00001))) + (peek(M, trunc(peek(V, 330) + 8 + 0.00001)) * peek(M, trunc(peek(V, 330) + 8 + 0.00001))))) / (2 * max(1e-9, (1 - (peek(M, trunc(peek(V, 330) + 9 + 0.00001)) * peek(M, trunc(peek(V, 330) + 9 + 0.00001)))))));\n    t13 = (peek(V, 329) + t12);\n    poke(V, t13, 329);\n    t14 = peek(V, 90);\n    t15 = (peek(V, 330) + t14);\n    poke(V, t15, 330);\n  }\n  t16 = ((abs((peek(V, 329) > 0 ? 1 : 0)) >= 0.00001) ? (1 / sqrt(abs(peek(V, 329)))) : 0);\n  poke(V, t16, 332);\n  poke(V, 0, 329);\n  t17 = peek(V, 93);\n  poke(V, t17, 330);\n  poke(V, 0, 333);\n  t18 = min(1048576, trunc(8));\n  for (t19 = 0; t19 < t18; t19 += 1) {\n    t20 = peek(M, trunc(peek(V, 330) + 10 + 0.00001));\n    t21 = (peek(V, 329) + t20);\n    poke(V, t21, 329);\n    t22 = peek(V, 92);\n    t23 = (peek(V, 330) + t22);\n    poke(V, t23, 330);\n    t24 = (peek(V, 333) + 1);\n    poke(V, t24, 333);\n  }\n  t25 = (peek(V, 113) / 64);\n  t26 = (peek(V, 329) * t25);\n  poke(V, t26, 329);\n  t27 = ((abs((((abs(peek(V, 146)) >= 0.00001) && (abs((peek(V, 329) > 0 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? (1 / sqrt(abs(peek(V, 329)))) : 0);\n  poke(V, t27, 334);\n  r = t27;\n  return r;\n}\n\nf_loss_move(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0;\n  r = 0;\n  t1 = peek(V, 88);\n  poke(V, t1, 336);\n  t2 = min(1048576, trunc(peek(V, 144)));\n  for (t3 = 0; t3 < t2; t3 += 1) {\n    t4 = trunc(peek(V, 336) + 7 + 0.00001);\n    t5 = ((peek(M, trunc(peek(V, 336) + 21 + 0.00001)) - peek(M, trunc(peek(V, 336) + 7 + 0.00001))) * p0);\n    t6 = (peek(M, t4) + t5);\n    poke(M, t6, t4);\n    t7 = trunc(peek(V, 336) + 8 + 0.00001);\n    t8 = ((peek(M, trunc(peek(V, 336) + 22 + 0.00001)) - peek(M, trunc(peek(V, 336) + 8 + 0.00001))) * p0);\n    t9 = (peek(M, t7) + t8);\n    poke(M, t9, t7);\n    t10 = peek(V, 87);\n    t11 = (peek(V, 336) + t10);\n    poke(V, t11, 336);\n  }\n  t12 = peek(V, 93);\n  poke(V, t12, 336);\n  t13 = min(1048576, trunc(8));\n  r = 0;\n  for (t14 = 0; t14 < t13; t14 += 1) {\n    t15 = trunc(peek(V, 336) + 4 + 0.00001);\n    t16 = ((peek(M, trunc(peek(V, 336) + 11 + 0.00001)) - peek(M, trunc(peek(V, 336) + 4 + 0.00001))) * p0);\n    t17 = (peek(M, t15) + t16);\n    poke(M, t17, t15);\n    t18 = trunc(peek(V, 336) + 5 + 0.00001);\n    t19 = ((peek(M, trunc(peek(V, 336) + 12 + 0.00001)) - peek(M, trunc(peek(V, 336) + 5 + 0.00001))) * p0);\n    t20 = (peek(M, t18) + t19);\n    poke(M, t20, t18);\n    t21 = peek(V, 92);\n    t22 = (peek(V, 336) + t21);\n    poke(V, t22, 336);\n    r = t22;\n  }\n  return r;\n}\n\nf_hp1(V, M, mq, p0) {\n  r = 0;\n  r = exp(((((-2) * 3.141592653589793) * p0) / peek(V, 80)));\n  return r;\n}\n\nf_lp1(V, M, mq, p0) {\n  r = 0;\n  r = (1 - exp(((((-2) * 3.141592653589793) * min(p0, (0.49 * peek(V, 80)))) / peek(V, 80))));\n  return r;\n}\n\nf_bq_lp(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0;\n  r = 0;\n  t1 = (((2 * 3.141592653589793) * min(p1, (0.45 * peek(V, 80)))) / peek(V, 80));\n  poke(V, t1, 344);\n  t2 = (sin(peek(V, 344)) / (2 * p2));\n  poke(V, t2, 345);\n  t3 = cos(peek(V, 344));\n  poke(V, t3, 346);\n  t4 = (1 + peek(V, 345));\n  poke(V, t4, 347);\n  t5 = trunc(p0 + 0.00001);\n  t6 = (((1 - peek(V, 346)) / 2) / peek(V, 347));\n  poke(M, t6, t5);\n  t7 = trunc(p0 + 1 + 0.00001);\n  t8 = ((1 - peek(V, 346)) / peek(V, 347));\n  poke(M, t8, t7);\n  t9 = trunc(p0 + 2 + 0.00001);\n  t10 = (((1 - peek(V, 346)) / 2) / peek(V, 347));\n  poke(M, t10, t9);\n  t11 = trunc(p0 + 3 + 0.00001);\n  t12 = (((-2) * peek(V, 346)) / peek(V, 347));\n  poke(M, t12, t11);\n  t13 = trunc(p0 + 4 + 0.00001);\n  t14 = ((1 - peek(V, 345)) / peek(V, 347));\n  poke(M, t14, t13);\n  r = t14;\n  return r;\n}\n\nf_rebuild(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0;\n  r = 0;\n  t1 = eel_bor(peek(V, 0), 0);\n  poke(V, t1, 134);\n  t2 = (peek(V, 2) / 100);\n  poke(V, t2, 135);\n  t3 = (pow(2, (peek(V, 5) / 12)) / peek(V, 135));\n  poke(V, t3, 136);\n  t4 = max(1, floor(((peek(V, 80) / 24000) + 0.5)));\n  poke(V, t4, 137);\n  t5 = p0;\n  poke(V, t5, 138);\n  poke(V, 0, 139);\n  if ((abs(p0) >= 0.00001)) {\n    t6 = peek(V, 125);\n    poke(V, t6, 140);\n    t7 = peek(V, 98);\n    poke(V, t7, 141);\n  }\n  t8 = peek(V, 135);\n  poke(V, t8, 142);\n  poke(V, 1, 143);\n  t9 = f_setup_material(V, M, mq);\n  t10 = peek(V, 144);\n  poke(V, t10, 198);\n  t11 = peek(V, 145);\n  poke(V, t11, 238);\n  t12 = peek(V, 146);\n  poke(V, t12, 262);\n  if ((abs(p0) >= 0.00001)) {\n    t13 = max(peek(V, 127), peek(V, 140));\n    poke(V, t13, 127);\n    t14 = peek(V, 125);\n    t15 = min(trunc((peek(V, 127) - peek(V, 125))), 8388608);\n    for (t16 = 0; t16 < t15; t16 += 1) {\n      poke(M, 0, trunc(t14 + t16 + 0.00001));\n    }\n    t17 = peek(V, 98);\n    t18 = min(trunc((peek(V, 99) - peek(V, 98))), 8388608);\n    for (t19 = 0; t19 < t18; t19 += 1) {\n      poke(M, 0, trunc(t17 + t19 + 0.00001));\n    }\n    t20 = peek(V, 140);\n    poke(V, t20, 127);\n    t21 = peek(V, 94);\n    t22 = min(trunc(8), 8388608);\n    for (t23 = 0; t23 < t22; t23 += 1) {\n      poke(M, 0, trunc(t21 + t23 + 0.00001));\n    }\n    poke(V, 0, 312);\n    poke(V, 0, 313);\n    poke(V, 0, 314);\n    poke(V, 0, 315);\n    poke(V, 0, 316);\n    poke(V, 0, 317);\n    poke(V, 0, 318);\n    poke(V, 0, 319);\n    poke(V, 0, 320);\n    poke(V, 0, 321);\n    poke(V, 0, 322);\n    poke(V, 0, 323);\n    poke(V, 0, 324);\n    poke(V, 0, 325);\n    poke(V, 0, 326);\n    poke(V, 0, 327);\n    poke(V, 1, 328);\n  }\n  t24 = f_engine_norms(V, M, mq);\n  t25 = (peek(V, 3) / 100);\n  poke(V, t25, 335);\n  if ((abs((((abs((abs(peek(V, 335) - 1) < 0.00001 ? 0 : 1)) >= 0.00001) || (abs((abs(peek(V, 4) - 0) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0, 138);\n    t26 = (peek(V, 135) * peek(V, 335));\n    poke(V, t26, 142);\n    t27 = pow(2, (peek(V, 4) / 50));\n    poke(V, t27, 143);\n    t28 = f_setup_material(V, M, mq);\n  }\n  if ((abs(p0) >= 0.00001)) {\n    t29 = f_loss_move(V, M, mq, 1);\n    poke(V, 0, 337);\n  }\n  else {\n    t30 = floor((0.4 * peek(V, 80)));\n    poke(V, t30, 337);\n  }\n  t31 = f_hp1(V, M, mq, peek(V, 172));\n  poke(V, t31, 338);\n  t32 = f_lp1(V, M, mq, peek(V, 173));\n  poke(V, t32, 339);\n  t33 = f_hp1(V, M, mq, peek(V, 175));\n  poke(V, t33, 340);\n  t34 = f_hp1(V, M, mq, peek(V, 176));\n  poke(V, t34, 341);\n  if ((abs((peek(V, 177) >= 20000 ? 1 : 0)) >= 0.00001)) {\n    t35 = 1;\n  }\n  else {\n    t36 = f_lp1(V, M, mq, peek(V, 177));\n    t35 = t36;\n  }\n  poke(V, t35, 342);\n  t37 = f_hp1(V, M, mq, peek(V, 164));\n  poke(V, t37, 343);\n  if ((abs((peek(V, 174) > 0 ? 1 : 0)) >= 0.00001)) {\n    t38 = f_bq_lp(V, M, mq, peek(V, 114), peek(V, 174), 0.707);\n  }\n  t39 = pow(10, (peek(V, 178) / 20));\n  poke(V, t39, 348);\n  t40 = exp(((-1) / (0.05 * peek(V, 80))));\n  poke(V, t40, 349);\n  r = t40;\n  return r;\n}\n\nf_bq_hp(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0;\n  r = 0;\n  t1 = (((2 * 3.141592653589793) * min(p1, (0.45 * peek(V, 80)))) / peek(V, 80));\n  poke(V, t1, 365);\n  t2 = (sin(peek(V, 365)) / (2 * p2));\n  poke(V, t2, 366);\n  t3 = cos(peek(V, 365));\n  poke(V, t3, 367);\n  t4 = (1 + peek(V, 366));\n  poke(V, t4, 368);\n  t5 = trunc(p0 + 0.00001);\n  t6 = (((1 + peek(V, 367)) / 2) / peek(V, 368));\n  poke(M, t6, t5);\n  t7 = trunc(p0 + 1 + 0.00001);\n  t8 = ((-(1 + peek(V, 367))) / peek(V, 368));\n  poke(M, t8, t7);\n  t9 = trunc(p0 + 2 + 0.00001);\n  t10 = (((1 + peek(V, 367)) / 2) / peek(V, 368));\n  poke(M, t10, t9);\n  t11 = trunc(p0 + 3 + 0.00001);\n  t12 = (((-2) * peek(V, 367)) / peek(V, 368));\n  poke(M, t12, t11);\n  t13 = trunc(p0 + 4 + 0.00001);\n  t14 = ((1 - peek(V, 366)) / peek(V, 368));\n  poke(M, t14, t13);\n  r = t14;\n  return r;\n}\n\nf_bq_off(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0;\n  r = 0;\n  t1 = trunc(p0 + 0.00001);\n  poke(M, 1, t1);\n  t2 = trunc(p0 + 1 + 0.00001);\n  t3 = trunc(p0 + 2 + 0.00001);\n  t4 = trunc(p0 + 3 + 0.00001);\n  t5 = trunc(p0 + 4 + 0.00001);\n  poke(M, 0, t5);\n  poke(M, 0, t4);\n  poke(M, 0, t3);\n  poke(M, 0, t2);\n  r = 0;\n  return r;\n}\n\nf_update_io(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0;\n  r = 0;\n  t1 = (peek(V, 1) / 100);\n  poke(V, t1, 352);\n  t2 = min(1, (2 * peek(V, 352)));\n  poke(V, t2, 353);\n  t3 = min(1, (2 * (1 - peek(V, 352))));\n  poke(V, t3, 354);\n  t4 = pow(10, (peek(V, 11) / 20));\n  poke(V, t4, 355);\n  t5 = (peek(V, 8) / 100);\n  poke(V, t5, 356);\n  t6 = floor(((peek(V, 6) * 0.001) * peek(V, 80)));\n  poke(V, t6, 357);\n  t7 = (peek(V, 7) / 100);\n  poke(V, t7, 358);\n  t8 = ((peek(V, 163) * peek(V, 165)) * ((0.3 + (12 * peek(V, 358))) + ((30 * peek(V, 358)) * peek(V, 358))));\n  poke(V, t8, 359);\n  t9 = (((peek(V, 169) * (0.2 + (2 * peek(V, 358)))) * 1500) / peek(V, 80));\n  poke(V, t9, 360);\n  t10 = (((peek(V, 170) * 1.2) * peek(V, 358)) * peek(V, 358));\n  poke(V, t10, 361);\n  t11 = ((0.08 * peek(V, 171)) * (0.2 + peek(V, 358)));\n  poke(V, t11, 362);\n  t12 = (peek(V, 9) > 20.5 ? 1 : 0);\n  poke(V, t12, 363);\n  t13 = (peek(V, 10) < 19999 ? 1 : 0);\n  poke(V, t13, 364);\n  if ((abs(peek(V, 363)) >= 0.00001)) {\n    t14 = f_bq_hp(V, M, mq, (peek(V, 114) + 5), peek(V, 9), 0.707);\n  }\n  else {\n    t15 = f_bq_off(V, M, mq, (peek(V, 114) + 5));\n  }\n  if ((abs(peek(V, 364)) >= 0.00001)) {\n    t16 = f_bq_lp(V, M, mq, (peek(V, 114) + 10), peek(V, 10), 0.707);\n  }\n  else {\n    t17 = f_bq_off(V, M, mq, (peek(V, 114) + 10));\n  }\n  t18 = floor((0.4 * peek(V, 80)));\n  poke(V, t18, 369);\n  r = t18;\n  return r;\n}\n\nf_snap_drive(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0;\n  r = 0;\n  t1 = peek(V, 359);\n  poke(V, t1, 370);\n  t2 = peek(V, 361);\n  poke(V, t2, 371);\n  t3 = peek(V, 362);\n  poke(V, t3, 372);\n  t4 = (1 / sqrt(abs((1 + (0.5 * peek(V, 370))))));\n  poke(V, t4, 373);\n  r = t4;\n  return r;\n}\n\nf_snap_cuts(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0;\n  r = 0;\n  t1 = (peek(V, 114) + 15);\n  t2 = (peek(V, 114) + 5);\n  t3 = min(trunc(10), 8388608);\n  if (t1 <= t2) {\n    for (t4 = 0; t4 < t3; t4 += 1) {\n      poke(M, peek(M, trunc(t2 + t4 + 0.00001)), trunc(t1 + t4 + 0.00001));\n    }\n  }\n  else {\n    for (t4 = t3 - 1; t4 >= 0; t4 -= 1) {\n      poke(M, peek(M, trunc(t2 + t4 + 0.00001)), trunc(t1 + t4 + 0.00001));\n    }\n  }\n  poke(V, 0, 369);\n  r = 0;\n  return r;\n}\n\nf_apply_params(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0;\n  r = 0;\n  if ((abs((((abs((((abs((abs(eel_bor(peek(V, 0), 0) - peek(V, 128)) < 0.00001 ? 0 : 1)) >= 0.00001) || (abs((abs(peek(V, 2) - peek(V, 132)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 5) - peek(V, 133)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    t1 = f_rebuild(V, M, mq, 1);\n  }\n  else {\n    if ((abs((((abs((abs(peek(V, 3) - peek(V, 350)) < 0.00001 ? 0 : 1)) >= 0.00001) || (abs((abs(peek(V, 4) - peek(V, 351)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t2 = f_rebuild(V, M, mq, 0);\n    }\n  }\n  t3 = eel_bor(peek(V, 0), 0);\n  poke(V, t3, 128);\n  t4 = peek(V, 2);\n  poke(V, t4, 132);\n  t5 = peek(V, 5);\n  poke(V, t5, 133);\n  t6 = peek(V, 3);\n  poke(V, t6, 350);\n  t7 = peek(V, 4);\n  poke(V, t7, 351);\n  t8 = f_update_io(V, M, mq);\n  if ((abs(peek(V, 328)) >= 0.00001)) {\n    t9 = f_snap_drive(V, M, mq);\n    poke(V, 0, 328);\n  }\n  if ((abs((peek(V, 131) < 0 ? 1 : 0)) >= 0.00001)) {\n    t10 = peek(V, 353);\n    poke(V, t10, 374);\n    t11 = peek(V, 354);\n    poke(V, t11, 375);\n    t12 = peek(V, 355);\n    poke(V, t12, 376);\n    t13 = peek(V, 356);\n    poke(V, t13, 377);\n    poke(V, 0, 131);\n    t14 = peek(V, 357);\n    poke(V, t14, 378);\n    poke(V, 0, 379);\n    t15 = f_snap_cuts(V, M, mq);\n    r = t15;\n  }\n  else {\n    r = 0;\n  }\n  return r;\n}\n\n// every sample\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0;\n  t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0;\n  t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0;\n  t49 = 0; t50 = 0; t51 = 0; t52 = 0; t53 = 0; t54 = 0; t55 = 0; t56 = 0; t57 = 0; t58 = 0; t59 = 0; t60 = 0; t61 = 0; t62 = 0; t63 = 0; t64 = 0;\n  t65 = 0; t66 = 0; t67 = 0; t68 = 0; t69 = 0; t70 = 0; t71 = 0; t72 = 0; t73 = 0; t74 = 0; t75 = 0; t76 = 0; t77 = 0; t78 = 0; t79 = 0; t80 = 0;\n  t81 = 0; t82 = 0; t83 = 0; t84 = 0; t85 = 0; t86 = 0; t87 = 0; t88 = 0; t89 = 0; t90 = 0; t91 = 0; t92 = 0; t93 = 0; t94 = 0; t95 = 0; t96 = 0;\n  t97 = 0; t98 = 0; t99 = 0; t100 = 0; t101 = 0; t102 = 0; t103 = 0; t104 = 0; t105 = 0; t106 = 0; t107 = 0; t108 = 0; t109 = 0; t110 = 0; t111 = 0; t112 = 0;\n  t113 = 0; t114 = 0; t115 = 0; t116 = 0; t117 = 0; t118 = 0; t119 = 0; t120 = 0; t121 = 0; t122 = 0; t123 = 0; t124 = 0; t125 = 0; t126 = 0; t127 = 0; t128 = 0;\n  t129 = 0; t130 = 0; t131 = 0; t132 = 0; t133 = 0; t134 = 0; t135 = 0; t136 = 0; t137 = 0; t138 = 0; t139 = 0; t140 = 0; t141 = 0; t142 = 0; t143 = 0; t144 = 0;\n  t145 = 0; t146 = 0; t147 = 0; t148 = 0; t149 = 0; t150 = 0; t151 = 0; t152 = 0; t153 = 0; t154 = 0; t155 = 0; t156 = 0; t157 = 0; t158 = 0; t159 = 0; t160 = 0;\n  t161 = 0; t162 = 0; t163 = 0; t164 = 0; t165 = 0; t166 = 0; t167 = 0; t168 = 0; t169 = 0; t170 = 0; t171 = 0; t172 = 0; t173 = 0; t174 = 0; t175 = 0; t176 = 0;\n  t177 = 0; t178 = 0; t179 = 0; t180 = 0; t181 = 0; t182 = 0; t183 = 0; t184 = 0; t185 = 0; t186 = 0; t187 = 0; t188 = 0; t189 = 0; t190 = 0; t191 = 0; t192 = 0;\n  t193 = 0; t194 = 0; t195 = 0; t196 = 0; t197 = 0; t198 = 0; t199 = 0; t200 = 0; t201 = 0; t202 = 0; t203 = 0; t204 = 0; t205 = 0; t206 = 0; t207 = 0; t208 = 0;\n  t209 = 0; t210 = 0; t211 = 0; t212 = 0; t213 = 0; t214 = 0; t215 = 0; t216 = 0; t217 = 0; t218 = 0; t219 = 0; t220 = 0; t221 = 0; t222 = 0; t223 = 0; t224 = 0;\n  t225 = 0; t226 = 0; t227 = 0; t228 = 0; t229 = 0; t230 = 0; t231 = 0; t232 = 0; t233 = 0; t234 = 0; t235 = 0; t236 = 0; t237 = 0; t238 = 0; t239 = 0; t240 = 0;\n  t241 = 0; t242 = 0; t243 = 0; t244 = 0; t245 = 0; t246 = 0; t247 = 0; t248 = 0; t249 = 0; t250 = 0; t251 = 0; t252 = 0; t253 = 0; t254 = 0; t255 = 0; t256 = 0;\n  t257 = 0; t258 = 0; t259 = 0; t260 = 0; t261 = 0; t262 = 0; t263 = 0; t264 = 0; t265 = 0; t266 = 0; t267 = 0; t268 = 0; t269 = 0; t270 = 0; t271 = 0; t272 = 0;\n  t273 = 0; t274 = 0; t275 = 0; t276 = 0; t277 = 0; t278 = 0; t279 = 0; t280 = 0; t281 = 0; t282 = 0; t283 = 0; t284 = 0; t285 = 0; t286 = 0; t287 = 0; t288 = 0;\n  t289 = 0; t290 = 0; t291 = 0; t292 = 0; t293 = 0; t294 = 0; t295 = 0; t296 = 0; t297 = 0; t298 = 0; t299 = 0; t300 = 0; t301 = 0; t302 = 0; t303 = 0; t304 = 0;\n  t305 = 0; t306 = 0; t307 = 0; t308 = 0; t309 = 0; t310 = 0; t311 = 0; t312 = 0; t313 = 0; t314 = 0; t315 = 0; t316 = 0; t317 = 0; t318 = 0; t319 = 0; t320 = 0;\n  t321 = 0; t322 = 0; t323 = 0; t324 = 0; t325 = 0; t326 = 0; t327 = 0; t328 = 0; t329 = 0; t330 = 0; t331 = 0; t332 = 0; t333 = 0; t334 = 0; t335 = 0; t336 = 0;\n  t337 = 0; t338 = 0; t339 = 0; t340 = 0; t341 = 0; t342 = 0; t343 = 0; t344 = 0; t345 = 0; t346 = 0; t347 = 0; t348 = 0; t349 = 0; t350 = 0; t351 = 0; t352 = 0;\n  t353 = 0; t354 = 0; t355 = 0; t356 = 0; t357 = 0; t358 = 0; t359 = 0; t360 = 0; t361 = 0; t362 = 0; t363 = 0; t364 = 0; t365 = 0; t366 = 0; t367 = 0; t368 = 0;\n  t369 = 0; t370 = 0; t371 = 0; t372 = 0; t373 = 0; t374 = 0; t375 = 0; t376 = 0; t377 = 0; t378 = 0; t379 = 0; t380 = 0; t381 = 0; t382 = 0; t383 = 0; t384 = 0;\n  t385 = 0; t386 = 0; t387 = 0; t388 = 0; t389 = 0; t390 = 0; t391 = 0; t392 = 0; t393 = 0; t394 = 0; t395 = 0; t396 = 0; t397 = 0; t398 = 0; t399 = 0; t400 = 0;\n  t401 = 0; t402 = 0; t403 = 0; t404 = 0;\n  moved = 0;\n  // @init and @slider, once\n  if (peek(V, 64) == 0) {\n    poke(V, slider1, 0);\n    poke(V, slider1, 65);\n    poke(V, slider2, 1);\n    poke(V, slider2, 66);\n    poke(V, slider3, 2);\n    poke(V, slider3, 67);\n    poke(V, slider4, 3);\n    poke(V, slider4, 68);\n    poke(V, slider5, 4);\n    poke(V, slider5, 69);\n    poke(V, slider6, 5);\n    poke(V, slider6, 70);\n    poke(V, slider7, 6);\n    poke(V, slider7, 71);\n    poke(V, slider8, 7);\n    poke(V, slider8, 72);\n    poke(V, slider9, 8);\n    poke(V, slider9, 73);\n    poke(V, slider10, 9);\n    poke(V, slider10, 74);\n    poke(V, slider11, 10);\n    poke(V, slider11, 75);\n    poke(V, slider12, 11);\n    poke(V, slider12, 76);\n    poke(V, slider13, 12);\n    poke(V, slider13, 77);\n    poke(V, slider14, 13);\n    poke(V, slider14, 78);\n    poke(V, 22222, 79);\n    poke(V, samplerate, 80);\n    poke(V, 2, 81);\n    poke(V, 32, 82);\n    poke(V, tempo, 83);\n    poke(V, ts_num, 84);\n    poke(V, ts_denom, 85);\n    poke(V, 32, 86);\n    poke(V, 24, 87);\n    poke(V, 0, 88);\n    poke(V, 64, 89);\n    poke(V, 12, 90);\n    poke(V, 1024, 91);\n    poke(V, 16, 92);\n    poke(V, 2048, 93);\n    poke(V, 2200, 94);\n    poke(V, 2210, 95);\n    poke(V, 2400, 96);\n    poke(V, 3100, 97);\n    poke(V, 4096, 98);\n    poke(V, 131072, 99);\n    poke(V, 131072, 100);\n    poke(V, 8300000, 101);\n    poke(V, 343.2, 102);\n    poke(V, 1.204, 103);\n    poke(V, 0.00001506, 104);\n    poke(V, 1.4017, 105);\n    poke(V, 0.708, 106);\n    t1 = (sqrt(abs(peek(V, 104))) + ((peek(V, 105) - 1) * sqrt(abs((peek(V, 104) / peek(V, 106))))));\n    poke(V, t1, 107);\n    poke(V, 0, 108);\n    t2 = min(1048576, trunc(8));\n    for (t3 = 0; t3 < t2; t3 += 1) {\n      t4 = trunc(peek(V, 95) + peek(V, 108) + 0.00001);\n      t5 = f_hsign(V, M, mq, 7, peek(V, 108));\n      poke(M, t5, t4);\n      t6 = trunc(peek(V, 95) + (8 + peek(V, 108)) + 0.00001);\n      t7 = f_hsign(V, M, mq, 4, peek(V, 108));\n      poke(M, t7, t6);\n      t8 = (peek(V, 108) + 1);\n      poke(V, t8, 108);\n    }\n    poke(V, 0, 108);\n    t9 = f_jz(V, M, mq, 2.4048, 0);\n    t10 = f_jz(V, M, mq, 3.8317, 1);\n    t11 = f_jz(V, M, mq, 5.1356, 2);\n    t12 = f_jz(V, M, mq, 5.5201, 0);\n    t13 = f_jz(V, M, mq, 6.3802, 3);\n    t14 = f_jz(V, M, mq, 7.0156, 1);\n    t15 = f_jz(V, M, mq, 7.5883, 4);\n    t16 = f_jz(V, M, mq, 8.4172, 2);\n    t17 = f_jz(V, M, mq, 8.6537, 0);\n    t18 = f_jz(V, M, mq, 8.7715, 5);\n    t19 = f_jz(V, M, mq, 9.761, 3);\n    t20 = f_jz(V, M, mq, 9.9361, 6);\n    t21 = f_jz(V, M, mq, 10.1735, 1);\n    t22 = f_jz(V, M, mq, 11.0647, 4);\n    t23 = f_jz(V, M, mq, 11.0864, 7);\n    t24 = f_jz(V, M, mq, 11.6198, 2);\n    t25 = f_jz(V, M, mq, 11.7915, 0);\n    t26 = f_jz(V, M, mq, 12.2251, 8);\n    t27 = f_jz(V, M, mq, 12.3386, 5);\n    t28 = f_jz(V, M, mq, 13.0152, 3);\n    t29 = f_jz(V, M, mq, 13.3237, 1);\n    t30 = f_jz(V, M, mq, 13.3543, 9);\n    t31 = f_jz(V, M, mq, 13.5893, 6);\n    t32 = f_jz(V, M, mq, 14.4755, 10);\n    poke(V, 3200, 111);\n    poke(V, 0, 108);\n    t33 = min(1048576, trunc(20));\n    for (t34 = 0; t34 < t33; t34 += 1) {\n      t35 = trunc(peek(V, 111) + peek(V, 108) + 0.00001);\n      poke(M, 0, t35);\n      t36 = (peek(V, 108) + 1);\n      poke(V, t36, 108);\n    }\n    t37 = trunc(peek(V, 111) + 0.00001);\n    poke(M, 0.4, t37);\n    t38 = trunc(peek(V, 111) + 1 + 0.00001);\n    poke(M, 2.1, t38);\n    t39 = trunc(peek(V, 111) + 2 + 0.00001);\n    poke(M, (-4.7), t39);\n    t40 = trunc(peek(V, 111) + 3 + 0.00001);\n    poke(M, (-6), t40);\n    t41 = trunc(peek(V, 111) + 4 + 0.00001);\n    poke(M, (-10.3), t41);\n    t42 = trunc(peek(V, 111) + 5 + 0.00001);\n    poke(M, (-6.1), t42);\n    t43 = trunc(peek(V, 111) + 6 + 0.00001);\n    poke(M, (-2.1), t43);\n    t44 = trunc(peek(V, 111) + 7 + 0.00001);\n    poke(M, 2.6, t44);\n    t45 = trunc(peek(V, 111) + 8 + 0.00001);\n    poke(M, (-15.6), t45);\n    t46 = trunc(peek(V, 111) + 9 + 0.00001);\n    poke(M, (-17.1), t46);\n    t47 = trunc(peek(V, 111) + 10 + 0.00001);\n    poke(M, (-2.9), t47);\n    t48 = trunc(peek(V, 111) + 11 + 0.00001);\n    poke(M, (-5.2), t48);\n    t49 = trunc(peek(V, 111) + 12 + 0.00001);\n    poke(M, (-5.7), t49);\n    t50 = trunc(peek(V, 111) + 13 + 0.00001);\n    poke(M, (-5.3), t50);\n    t51 = trunc(peek(V, 111) + 14 + 0.00001);\n    poke(M, (-14), t51);\n    t52 = trunc(peek(V, 111) + 15 + 0.00001);\n    poke(M, 3, t52);\n    t53 = trunc(peek(V, 111) + 16 + 0.00001);\n    poke(M, (-4.7), t53);\n    t54 = trunc(peek(V, 111) + 17 + 0.00001);\n    poke(M, (-7.6), t54);\n    t55 = trunc(peek(V, 111) + 18 + 0.00001);\n    poke(M, (-11.8), t55);\n    t56 = trunc(peek(V, 111) + 19 + 0.00001);\n    poke(M, 1.5, t56);\n    poke(V, (-0.9), 112);\n    poke(V, 0.65, 113);\n    poke(V, 3300, 114);\n    poke(V, 3400, 115);\n    t57 = f_ui_knob(V, M, mq, 0, 2, 0, 100, 0, 35, 0.1);\n    t58 = f_ui_knob(V, M, mq, 1, 3, 25, 400, 1, 100, 1);\n    t59 = f_ui_knob(V, M, mq, 2, 4, 10, 400, 1, 100, 1);\n    t60 = f_ui_knob(V, M, mq, 3, 5, (-100), 100, 0, 0, 1);\n    t61 = f_ui_knob(V, M, mq, 4, 6, (-12), 12, 0, 0, 0.1);\n    t62 = f_ui_knob(V, M, mq, 5, 7, 0, 250, 0, 0, 1);\n    t63 = f_ui_knob(V, M, mq, 6, 8, 0, 100, 0, 30, 1);\n    t64 = f_ui_knob(V, M, mq, 7, 9, 0, 150, 0, 100, 1);\n    t65 = f_ui_knob(V, M, mq, 8, 10, 20, 1000, 1, 20, 1);\n    t66 = f_ui_knob(V, M, mq, 9, 11, 1000, 20000, 1, 20000, 10);\n    t67 = f_ui_knob(V, M, mq, 10, 12, (-24), 12, 0, 0, 0.1);\n    poke(V, 20, 116);\n    poke(V, 126, 117);\n    poke(V, 127, 118);\n    poke(V, 1, 119);\n    poke(V, (-1), 120);\n    poke(V, (-1), 121);\n    t68 = (floor((0.26 * peek(V, 80))) + 4);\n    poke(V, t68, 122);\n    t69 = peek(V, 100);\n    poke(V, t69, 123);\n    t70 = (peek(V, 123) + peek(V, 122));\n    poke(V, t70, 124);\n    t71 = (peek(V, 124) + peek(V, 122));\n    poke(V, t71, 125);\n    t72 = peek(V, 123);\n    t73 = min(trunc((2 * peek(V, 122))), 8388608);\n    for (t74 = 0; t74 < t73; t74 += 1) {\n      poke(M, 0, trunc(t72 + t74 + 0.00001));\n    }\n    poke(V, 0, 126);\n    t75 = peek(V, 125);\n    poke(V, t75, 127);\n    poke(V, (-1), 128);\n    poke(V, 0, 129);\n    t76 = 1e-20;\n    poke(V, t76, 130);\n    poke(V, (-1), 131);\n    t77 = f_apply_params(V, M, mq);\n    poke(V, 1, 64);\n  }\n  // a moved slider runs @slider\n  moved = 0;\n  if (slider1 != peek(V, 65)) {\n    poke(V, slider1, 65);\n    poke(V, slider1, 0);\n    moved = 1;\n  }\n  if (slider2 != peek(V, 66)) {\n    poke(V, slider2, 66);\n    poke(V, slider2, 1);\n    moved = 1;\n  }\n  if (slider3 != peek(V, 67)) {\n    poke(V, slider3, 67);\n    poke(V, slider3, 2);\n    moved = 1;\n  }\n  if (slider4 != peek(V, 68)) {\n    poke(V, slider4, 68);\n    poke(V, slider4, 3);\n    moved = 1;\n  }\n  if (slider5 != peek(V, 69)) {\n    poke(V, slider5, 69);\n    poke(V, slider5, 4);\n    moved = 1;\n  }\n  if (slider6 != peek(V, 70)) {\n    poke(V, slider6, 70);\n    poke(V, slider6, 5);\n    moved = 1;\n  }\n  if (slider7 != peek(V, 71)) {\n    poke(V, slider7, 71);\n    poke(V, slider7, 6);\n    moved = 1;\n  }\n  if (slider8 != peek(V, 72)) {\n    poke(V, slider8, 72);\n    poke(V, slider8, 7);\n    moved = 1;\n  }\n  if (slider9 != peek(V, 73)) {\n    poke(V, slider9, 73);\n    poke(V, slider9, 8);\n    moved = 1;\n  }\n  if (slider10 != peek(V, 74)) {\n    poke(V, slider10, 74);\n    poke(V, slider10, 9);\n    moved = 1;\n  }\n  if (slider11 != peek(V, 75)) {\n    poke(V, slider11, 75);\n    poke(V, slider11, 10);\n    moved = 1;\n  }\n  if (slider12 != peek(V, 76)) {\n    poke(V, slider12, 76);\n    poke(V, slider12, 11);\n    moved = 1;\n  }\n  if (slider13 != peek(V, 77)) {\n    poke(V, slider13, 77);\n    poke(V, slider13, 12);\n    moved = 1;\n  }\n  if (slider14 != peek(V, 78)) {\n    poke(V, slider14, 78);\n    poke(V, slider14, 13);\n    moved = 1;\n  }\n  if (moved != 0) {\n    t78 = f_apply_params(V, M, mq);\n  }\n  // @block, every 32 samples\n  if (peek(V, 380) <= 0) {\n    poke(V, 32, 380);\n    poke(V, tempo, 83);\n    poke(V, play_state, 381);\n    poke(V, beat_position, 382);\n    poke(V, beat_position * 60 / max(1, tempo), 383);\n    poke(V, ts_num, 84);\n    poke(V, ts_denom, 85);\n    t79 = (1 - exp(((-1) / (0.02 * peek(V, 80)))));\n    poke(V, t79, 384);\n    t80 = (1 / (0.02 * peek(V, 80)));\n    poke(V, t80, 385);\n    if ((abs(peek(V, 386)) >= 0.00001)) {\n      poke(V, 0, 386);\n      t81 = f_apply_params(V, M, mq);\n    }\n    t82 = exp(((-1) / (0.3 * peek(V, 80))));\n    poke(V, t82, 387);\n  }\n  poke(V, peek(V, 380) - 1, 380);\n  // @sample\n  poke(V, in1, 388);\n  poke(V, in2, 389);\n  t83 = ((peek(V, 353) - peek(V, 374)) * peek(V, 384));\n  t84 = (peek(V, 374) + t83);\n  poke(V, t84, 374);\n  t85 = ((peek(V, 354) - peek(V, 375)) * peek(V, 384));\n  t86 = (peek(V, 375) + t85);\n  poke(V, t86, 375);\n  t87 = ((peek(V, 355) - peek(V, 376)) * peek(V, 384));\n  t88 = (peek(V, 376) + t87);\n  poke(V, t88, 376);\n  t89 = ((peek(V, 356) - peek(V, 377)) * peek(V, 384));\n  t90 = (peek(V, 377) + t89);\n  poke(V, t90, 377);\n  t91 = ((peek(V, 359) - peek(V, 370)) * peek(V, 384));\n  t92 = (peek(V, 370) + t91);\n  poke(V, t92, 370);\n  t93 = ((peek(V, 361) - peek(V, 371)) * peek(V, 384));\n  t94 = (peek(V, 371) + t93);\n  poke(V, t94, 371);\n  t95 = ((peek(V, 362) - peek(V, 372)) * peek(V, 384));\n  t96 = (peek(V, 372) + t95);\n  poke(V, t96, 372);\n  if ((abs((abs(peek(V, 370) - peek(V, 359)) < 0.00001 ? 0 : 1)) >= 0.00001)) {\n    t97 = (1 / sqrt(abs((1 + (0.5 * peek(V, 370))))));\n    poke(V, t97, 373);\n  }\n  if ((abs((peek(V, 337) > 0 ? 1 : 0)) >= 0.00001)) {\n    t98 = (peek(V, 337) - 1);\n    poke(V, t98, 337);\n    t99 = f_loss_move(V, M, mq, ((abs((peek(V, 337) > 0 ? 1 : 0)) >= 0.00001) ? peek(V, 384) : 1));\n  }\n  if ((abs((peek(V, 369) > 0 ? 1 : 0)) >= 0.00001)) {\n    t100 = (peek(V, 369) - 1);\n    poke(V, t100, 369);\n    t101 = (peek(V, 114) + 15);\n    poke(V, t101, 390);\n    if ((abs((peek(V, 369) > 0 ? 1 : 0)) >= 0.00001)) {\n      t102 = min(1048576, trunc(10));\n      for (t103 = 0; t103 < t102; t103 += 1) {\n        t104 = trunc(peek(V, 390) + 0.00001);\n        t105 = ((peek(M, trunc(peek(V, 390) + (-10) + 0.00001)) - peek(M, trunc(peek(V, 390) + 0.00001))) * peek(V, 384));\n        t106 = (peek(M, t104) + t105);\n        poke(M, t106, t104);\n        t107 = (peek(V, 390) + 1);\n        poke(V, t107, 390);\n      }\n    }\n    else {\n      t108 = f_snap_cuts(V, M, mq);\n    }\n  }\n  t109 = peek(V, 388);\n  poke(V, t109, 391);\n  t110 = peek(V, 389);\n  poke(V, t110, 392);\n  t111 = trunc(peek(V, 123) + peek(V, 126) + 0.00001);\n  t112 = peek(V, 391);\n  poke(M, t112, t111);\n  t113 = trunc(peek(V, 124) + peek(V, 126) + 0.00001);\n  t114 = peek(V, 392);\n  poke(M, t114, t113);\n  t115 = (peek(V, 126) - peek(V, 378));\n  poke(V, t115, 393);\n  if ((abs((peek(V, 393) < 0 ? 1 : 0)) >= 0.00001)) {\n    t116 = peek(V, 122);\n    t117 = (peek(V, 393) + t116);\n    poke(V, t117, 393);\n  }\n  t118 = peek(M, trunc(peek(V, 123) + peek(V, 393) + 0.00001));\n  poke(V, t118, 394);\n  t119 = peek(M, trunc(peek(V, 124) + peek(V, 393) + 0.00001));\n  poke(V, t119, 395);\n  if ((abs((((abs((abs(peek(V, 379) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) && (abs((abs(peek(V, 357) - peek(V, 378)) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    t120 = peek(V, 357);\n    poke(V, t120, 396);\n    t121 = peek(V, 385);\n    poke(V, t121, 379);\n  }\n  if ((abs((peek(V, 379) > 0 ? 1 : 0)) >= 0.00001)) {\n    t122 = (peek(V, 126) - peek(V, 396));\n    poke(V, t122, 393);\n    if ((abs((peek(V, 393) < 0 ? 1 : 0)) >= 0.00001)) {\n      t123 = peek(V, 122);\n      t124 = (peek(V, 393) + t123);\n      poke(V, t124, 393);\n    }\n    t125 = ((peek(M, trunc(peek(V, 123) + peek(V, 393) + 0.00001)) - peek(V, 394)) * peek(V, 379));\n    t126 = (peek(V, 394) + t125);\n    poke(V, t126, 394);\n    t127 = ((peek(M, trunc(peek(V, 124) + peek(V, 393) + 0.00001)) - peek(V, 395)) * peek(V, 379));\n    t128 = (peek(V, 395) + t127);\n    poke(V, t128, 395);\n    t129 = peek(V, 385);\n    t130 = (peek(V, 379) + t129);\n    poke(V, t130, 379);\n    if ((abs((peek(V, 379) >= 1 ? 1 : 0)) >= 0.00001)) {\n      poke(V, 0, 379);\n      t131 = peek(V, 396);\n      poke(V, t131, 378);\n    }\n  }\n  t132 = (peek(V, 126) + 1);\n  poke(V, t132, 126);\n  if ((abs((peek(V, 126) >= peek(V, 122) ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0, 126);\n  }\n  t133 = (0.5 * (peek(V, 394) + peek(V, 395)));\n  poke(V, t133, 397);\n  t134 = (0.5 * (peek(V, 394) - peek(V, 395)));\n  poke(V, t134, 398);\n  t135 = (peek(V, 338) * ((peek(V, 399) + peek(V, 397)) - peek(V, 400)));\n  poke(V, t135, 399);\n  t136 = peek(V, 397);\n  poke(V, t136, 400);\n  t137 = (peek(V, 339) * (peek(V, 399) - peek(V, 401)));\n  t138 = (peek(V, 401) + t137);\n  poke(V, t138, 401);\n  t139 = peek(V, 401);\n  poke(V, t139, 402);\n  t140 = (peek(V, 338) * ((peek(V, 403) + peek(V, 398)) - peek(V, 404)));\n  poke(V, t140, 403);\n  t141 = peek(V, 398);\n  poke(V, t141, 404);\n  t142 = peek(V, 403);\n  poke(V, t142, 405);\n  t143 = abs(peek(V, 402));\n  poke(V, t143, 406);\n  t144 = ((abs((peek(V, 406) > peek(V, 407) ? 1 : 0)) >= 0.00001) ? peek(V, 406) : (peek(V, 407) * peek(V, 349)));\n  poke(V, t144, 407);\n  t145 = (-peek(V, 130));\n  poke(V, t145, 130);\n  t146 = (peek(V, 129) + 1);\n  poke(V, t146, 129);\n  if ((abs((peek(V, 129) >= 720720 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0, 129);\n  }\n  if ((abs((peek(V, 169) > 0 ? 1 : 0)) >= 0.00001)) {\n    poke(V, peek(V, 79) * 16807 - 2147483647 * floor(peek(V, 79) * 16807 / 2147483647), 79);\n    if ((abs(((peek(V, 79) / 2147483647 * 1) < (peek(V, 360) * min(1, (4 * peek(V, 407)))) ? 1 : 0)) >= 0.00001)) {\n      poke(V, peek(V, 79) * 16807 - 2147483647 * floor(peek(V, 79) * 16807 / 2147483647), 79);\n      t147 = (((peek(V, 79) / 2147483647 * 2) - 1) * (0.2 + peek(V, 407)));\n    }\n    else {\n      t147 = 0;\n    }\n    poke(V, t147, 408);\n  }\n  else {\n    poke(V, 0, 408);\n  }\n  poke(V, 0, 409);\n  poke(V, 0, 410);\n  if ((abs((peek(V, 144) > 0 ? 1 : 0)) >= 0.00001)) {\n    t148 = (peek(V, 402) * peek(V, 151));\n    poke(V, t148, 411);\n    if ((abs((peek(V, 174) > 0 ? 1 : 0)) >= 0.00001)) {\n      t149 = (((((peek(M, trunc(peek(V, 114) + 0.00001)) * peek(V, 411)) + (peek(M, trunc(peek(V, 114) + 1 + 0.00001)) * peek(V, 325))) + (peek(M, trunc(peek(V, 114) + 2 + 0.00001)) * peek(V, 324))) - (peek(M, trunc(peek(V, 114) + 3 + 0.00001)) * peek(V, 323))) - (peek(M, trunc(peek(V, 114) + 4 + 0.00001)) * peek(V, 322)));\n      poke(V, t149, 412);\n      t150 = peek(V, 325);\n      poke(V, t150, 324);\n      t151 = peek(V, 411);\n      poke(V, t151, 325);\n      t152 = peek(V, 323);\n      poke(V, t152, 322);\n      t153 = peek(V, 412);\n      poke(V, t153, 323);\n      t154 = (((((peek(M, trunc(peek(V, 114) + 0.00001)) * peek(V, 412)) + (peek(M, trunc(peek(V, 114) + 1 + 0.00001)) * peek(V, 321))) + (peek(M, trunc(peek(V, 114) + 2 + 0.00001)) * peek(V, 320))) - (peek(M, trunc(peek(V, 114) + 3 + 0.00001)) * peek(V, 319))) - (peek(M, trunc(peek(V, 114) + 4 + 0.00001)) * peek(V, 318)));\n      poke(V, t154, 413);\n      t155 = peek(V, 321);\n      poke(V, t155, 320);\n      t156 = peek(V, 412);\n      poke(V, t156, 321);\n      t157 = peek(V, 319);\n      poke(V, t157, 318);\n      t158 = peek(V, 413);\n      poke(V, t158, 319);\n      t159 = peek(V, 413);\n      poke(V, t159, 411);\n    }\n    t160 = peek(V, 130);\n    t161 = (peek(V, 411) + t160);\n    poke(V, t161, 411);\n    t162 = peek(V, 88);\n    poke(V, t162, 414);\n    t163 = min(1048576, trunc(peek(V, 144)));\n    for (t164 = 0; t164 < t163; t164 += 1) {\n      t165 = peek(M, trunc(peek(V, 414) + 0.00001));\n      poke(V, t165, 415);\n      t166 = peek(M, trunc(peek(V, 414) + 1 + 0.00001));\n      poke(V, t166, 416);\n      t167 = peek(M, trunc(peek(V, 414) + 2 + 0.00001));\n      poke(V, t167, 417);\n      t168 = (peek(V, 417) - peek(M, trunc(peek(V, 414) + 3 + 0.00001)));\n      poke(V, t168, 418);\n      if ((abs((peek(V, 418) < 0 ? 1 : 0)) >= 0.00001)) {\n        t169 = peek(V, 416);\n        t170 = (peek(V, 418) + t169);\n        poke(V, t170, 418);\n      }\n      t171 = peek(M, trunc(peek(V, 415) + peek(V, 418) + 0.00001));\n      poke(V, t171, 419);\n      t172 = ((peek(M, trunc(peek(V, 414) + 4 + 0.00001)) * (peek(V, 419) - peek(M, trunc(peek(V, 414) + 6 + 0.00001)))) + peek(M, trunc(peek(V, 414) + 5 + 0.00001)));\n      poke(V, t172, 420);\n      t173 = trunc(peek(V, 414) + 5 + 0.00001);\n      t174 = peek(V, 419);\n      poke(M, t174, t173);\n      t175 = trunc(peek(V, 414) + 6 + 0.00001);\n      t176 = peek(V, 420);\n      poke(M, t176, t175);\n      t177 = ((peek(M, trunc(peek(V, 414) + 7 + 0.00001)) * peek(V, 420)) + (peek(M, trunc(peek(V, 414) + 8 + 0.00001)) * peek(M, trunc(peek(V, 414) + 9 + 0.00001))));\n      poke(V, t177, 420);\n      t178 = trunc(peek(V, 414) + 9 + 0.00001);\n      t179 = peek(V, 420);\n      poke(M, t179, t178);\n      t180 = peek(M, trunc(peek(V, 414) + 10 + 0.00001));\n      poke(V, t180, 421);\n      if ((abs((peek(V, 421) > 0 ? 1 : 0)) >= 0.00001)) {\n        t181 = peek(M, trunc(peek(V, 414) + 11 + 0.00001));\n        poke(V, t181, 422);\n        t182 = peek(M, trunc(peek(V, 414) + 12 + 0.00001));\n        poke(V, t182, 423);\n        t183 = (peek(M, trunc(peek(V, 414) + 13 + 0.00001)) + eel_mod(peek(V, 129), peek(V, 423)));\n        poke(V, t183, 424);\n        t184 = (2 * peek(V, 423));\n        poke(V, t184, 425);\n        t185 = min(1048576, trunc(peek(V, 421)));\n        for (t186 = 0; t186 < t185; t186 += 1) {\n          t187 = peek(M, trunc(peek(V, 424) + 0.00001));\n          poke(V, t187, 426);\n          t188 = peek(M, trunc(peek(V, 424) + peek(V, 423) + 0.00001));\n          poke(V, t188, 427);\n          t189 = ((peek(V, 422) * (peek(V, 420) - peek(V, 427))) + peek(V, 426));\n          poke(V, t189, 428);\n          t190 = trunc(peek(V, 424) + 0.00001);\n          t191 = peek(V, 420);\n          poke(M, t191, t190);\n          t192 = trunc(peek(V, 424) + peek(V, 423) + 0.00001);\n          t193 = peek(V, 428);\n          poke(M, t193, t192);\n          t194 = peek(V, 428);\n          poke(V, t194, 420);\n          t195 = peek(V, 425);\n          t196 = (peek(V, 424) + t195);\n          poke(V, t196, 424);\n        }\n      }\n      t197 = (peek(V, 420) * peek(M, trunc(peek(V, 414) + 15 + 0.00001)));\n      t198 = (peek(V, 410) + t197);\n      poke(V, t198, 410);\n      t199 = (peek(V, 420) * peek(M, trunc(peek(V, 414) + 16 + 0.00001)));\n      t200 = (peek(V, 409) + t199);\n      poke(V, t200, 409);\n      t201 = abs(peek(V, 420));\n      poke(V, t201, 429);\n      t202 = trunc(peek(V, 414) + 20 + 0.00001);\n      t203 = ((abs((peek(V, 429) > peek(M, trunc(peek(V, 414) + 20 + 0.00001)) ? 1 : 0)) >= 0.00001) ? peek(V, 429) : (peek(M, trunc(peek(V, 414) + 20 + 0.00001)) * 0.9995));\n      poke(M, t203, t202);\n      t204 = trunc(peek(V, 415) + peek(V, 417) + 0.00001);\n      t205 = (peek(V, 420) + (peek(V, 411) * peek(M, trunc(peek(V, 414) + 14 + 0.00001))));\n      poke(M, t205, t204);\n      t206 = (peek(V, 417) + 1);\n      poke(V, t206, 417);\n      if ((abs((peek(V, 417) >= peek(V, 416) ? 1 : 0)) >= 0.00001)) {\n        poke(V, 0, 417);\n      }\n      t207 = trunc(peek(V, 414) + 2 + 0.00001);\n      t208 = peek(V, 417);\n      poke(M, t208, t207);\n      t209 = peek(V, 87);\n      t210 = (peek(V, 414) + t209);\n      poke(V, t210, 414);\n    }\n    t211 = peek(V, 331);\n    t212 = (peek(V, 410) * t211);\n    poke(V, t212, 410);\n    t213 = peek(V, 331);\n    t214 = (peek(V, 409) * t213);\n    poke(V, t214, 409);\n  }\n  t215 = (0.5 * (peek(V, 410) + peek(V, 409)));\n  poke(V, t215, 430);\n  poke(V, 0, 431);\n  poke(V, 0, 432);\n  if ((abs((peek(V, 145) > 0 ? 1 : 0)) >= 0.00001)) {\n    t216 = (((((peek(V, 402) * peek(V, 150)) + (peek(V, 430) * peek(V, 154))) + ((peek(V, 313) * peek(V, 373)) * peek(V, 159))) + (peek(V, 408) * peek(V, 167))) + peek(V, 130));\n    poke(V, t216, 433);\n    t217 = peek(V, 317);\n    poke(V, t217, 434);\n    t218 = peek(V, 91);\n    poke(V, t218, 414);\n    t219 = min(1048576, trunc(peek(V, 145)));\n    for (t220 = 0; t220 < t219; t220 += 1) {\n      t221 = ((((peek(M, trunc(peek(V, 414) + 0.00001)) - (peek(V, 434) * peek(M, trunc(peek(V, 414) + 6 + 0.00001)))) * peek(M, trunc(peek(V, 414) + 2 + 0.00001))) - (peek(M, trunc(peek(V, 414) + 1 + 0.00001)) * peek(M, trunc(peek(V, 414) + 3 + 0.00001)))) + peek(V, 433));\n      poke(V, t221, 420);\n      t222 = trunc(peek(V, 414) + 3 + 0.00001);\n      t223 = peek(M, trunc(peek(V, 414) + 2 + 0.00001));\n      poke(M, t223, t222);\n      t224 = trunc(peek(V, 414) + 2 + 0.00001);\n      t225 = peek(V, 420);\n      poke(M, t225, t224);\n      t226 = (peek(V, 420) * peek(M, trunc(peek(V, 414) + 4 + 0.00001)));\n      t227 = (peek(V, 432) + t226);\n      poke(V, t227, 432);\n      t228 = (peek(V, 420) * peek(M, trunc(peek(V, 414) + 5 + 0.00001)));\n      t229 = (peek(V, 431) + t228);\n      poke(V, t229, 431);\n      t230 = peek(V, 90);\n      t231 = (peek(V, 414) + t230);\n      poke(V, t231, 414);\n    }\n    t232 = peek(V, 332);\n    t233 = (peek(V, 432) * t232);\n    poke(V, t233, 432);\n    t234 = peek(V, 332);\n    t235 = (peek(V, 431) * t234);\n    poke(V, t235, 431);\n  }\n  t236 = (0.5 * (peek(V, 432) + peek(V, 431)));\n  poke(V, t236, 435);\n  if ((abs((peek(V, 171) > 0 ? 1 : 0)) >= 0.00001)) {\n    t237 = abs(peek(V, 435));\n    poke(V, t237, 436);\n    t238 = ((abs((peek(V, 436) > peek(V, 316) ? 1 : 0)) >= 0.00001) ? peek(V, 436) : (peek(V, 316) * peek(V, 349)));\n    poke(V, t238, 316);\n    t239 = min(0.06, (peek(V, 372) * peek(V, 316)));\n    poke(V, t239, 317);\n  }\n  if ((abs((peek(V, 170) > 0 ? 1 : 0)) >= 0.00001)) {\n    t240 = ((peek(V, 435) * peek(V, 435)) * peek(V, 371));\n    poke(V, t240, 437);\n    t241 = (0.995 * ((peek(V, 315) + peek(V, 437)) - peek(V, 314)));\n    poke(V, t241, 315);\n    t242 = peek(V, 437);\n    poke(V, t242, 314);\n  }\n  poke(V, 0, 438);\n  poke(V, 0, 439);\n  if ((abs(peek(V, 146)) >= 0.00001)) {\n    t243 = ((((((peek(V, 402) * peek(V, 149)) + (peek(V, 430) * peek(V, 153))) + (peek(V, 435) * peek(V, 152))) + peek(V, 315)) + (peek(V, 408) * peek(V, 168))) + peek(V, 130));\n    poke(V, t243, 440);\n    t244 = (peek(V, 340) * ((peek(V, 327) + peek(V, 440)) - peek(V, 326)));\n    poke(V, t244, 327);\n    t245 = peek(V, 440);\n    poke(V, t245, 326);\n    t246 = peek(V, 327);\n    poke(V, t246, 440);\n    t247 = (peek(V, 405) * peek(V, 149));\n    poke(V, t247, 441);\n    t248 = peek(V, 93);\n    poke(V, t248, 442);\n    poke(V, 0, 108);\n    t249 = min(1048576, trunc(8));\n    for (t250 = 0; t250 < t249; t250 += 1) {\n      t251 = peek(M, trunc(peek(V, 442) + 0.00001));\n      poke(V, t251, 415);\n      t252 = (peek(M, trunc(peek(V, 442) + 2 + 0.00001)) - peek(M, trunc(peek(V, 442) + 3 + 0.00001)));\n      poke(V, t252, 418);\n      if ((abs((peek(V, 418) < 0 ? 1 : 0)) >= 0.00001)) {\n        t253 = peek(M, trunc(peek(V, 442) + 1 + 0.00001));\n        t254 = (peek(V, 418) + t253);\n        poke(V, t254, 418);\n      }\n      t255 = peek(M, trunc(peek(V, 415) + peek(V, 418) + 0.00001));\n      poke(V, t255, 420);\n      t256 = ((peek(M, trunc(peek(V, 442) + 4 + 0.00001)) * peek(V, 420)) + (peek(M, trunc(peek(V, 442) + 5 + 0.00001)) * peek(M, trunc(peek(V, 442) + 6 + 0.00001))));\n      poke(V, t256, 420);\n      t257 = trunc(peek(V, 442) + 6 + 0.00001);\n      t258 = peek(V, 420);\n      poke(M, t258, t257);\n      t259 = peek(M, trunc(peek(V, 442) + 7 + 0.00001));\n      poke(V, t259, 421);\n      if ((abs((peek(V, 421) > 0 ? 1 : 0)) >= 0.00001)) {\n        t260 = peek(M, trunc(peek(V, 442) + 8 + 0.00001));\n        poke(V, t260, 422);\n        t261 = peek(M, trunc(peek(V, 442) + 9 + 0.00001));\n        poke(V, t261, 424);\n        t262 = min(1048576, trunc(peek(V, 421)));\n        for (t263 = 0; t263 < t262; t263 += 1) {\n          t264 = peek(M, trunc(peek(V, 424) + 0.00001));\n          poke(V, t264, 426);\n          t265 = peek(M, trunc(peek(V, 424) + 1 + 0.00001));\n          poke(V, t265, 427);\n          t266 = ((peek(V, 422) * (peek(V, 420) - peek(V, 427))) + peek(V, 426));\n          poke(V, t266, 428);\n          t267 = trunc(peek(V, 424) + 0.00001);\n          t268 = peek(V, 420);\n          poke(M, t268, t267);\n          t269 = trunc(peek(V, 424) + 1 + 0.00001);\n          t270 = peek(V, 428);\n          poke(M, t270, t269);\n          t271 = peek(V, 428);\n          poke(V, t271, 420);\n          t272 = (peek(V, 424) + 2);\n          poke(V, t272, 424);\n        }\n      }\n      t273 = trunc(peek(V, 94) + peek(V, 108) + 0.00001);\n      t274 = peek(V, 420);\n      poke(M, t274, t273);\n      t275 = peek(V, 92);\n      t276 = (peek(V, 442) + t275);\n      poke(V, t276, 442);\n      t277 = (peek(V, 108) + 1);\n      poke(V, t277, 108);\n    }\n    t278 = peek(M, trunc(peek(V, 94) + 0.00001));\n    poke(V, t278, 443);\n    t279 = peek(M, trunc(peek(V, 94) + 1 + 0.00001));\n    poke(V, t279, 444);\n    t280 = peek(M, trunc(peek(V, 94) + 2 + 0.00001));\n    poke(V, t280, 445);\n    t281 = peek(M, trunc(peek(V, 94) + 3 + 0.00001));\n    poke(V, t281, 446);\n    t282 = peek(M, trunc(peek(V, 94) + 4 + 0.00001));\n    poke(V, t282, 447);\n    t283 = peek(M, trunc(peek(V, 94) + 5 + 0.00001));\n    poke(V, t283, 448);\n    t284 = peek(M, trunc(peek(V, 94) + 6 + 0.00001));\n    poke(V, t284, 449);\n    t285 = peek(M, trunc(peek(V, 94) + 7 + 0.00001));\n    poke(V, t285, 450);\n    t286 = ((((((((peek(V, 443) - peek(V, 444)) + peek(V, 445)) - peek(V, 446)) + peek(V, 447)) - peek(V, 448)) + peek(V, 449)) - peek(V, 450)) * 0.35355339);\n    poke(V, t286, 439);\n    t287 = ((((((((peek(V, 443) + peek(V, 444)) - peek(V, 445)) - peek(V, 446)) + peek(V, 447)) + peek(V, 448)) - peek(V, 449)) - peek(V, 450)) * 0.35355339);\n    poke(V, t287, 438);\n    t288 = (peek(V, 443) + peek(V, 444));\n    poke(V, t288, 451);\n    t289 = (peek(V, 443) - peek(V, 444));\n    poke(V, t289, 452);\n    t290 = (peek(V, 445) + peek(V, 446));\n    poke(V, t290, 453);\n    t291 = (peek(V, 445) - peek(V, 446));\n    poke(V, t291, 454);\n    t292 = (peek(V, 447) + peek(V, 448));\n    poke(V, t292, 455);\n    t293 = (peek(V, 447) - peek(V, 448));\n    poke(V, t293, 456);\n    t294 = (peek(V, 449) + peek(V, 450));\n    poke(V, t294, 457);\n    t295 = (peek(V, 449) - peek(V, 450));\n    poke(V, t295, 458);\n    t296 = (peek(V, 451) + peek(V, 453));\n    poke(V, t296, 459);\n    t297 = (peek(V, 451) - peek(V, 453));\n    poke(V, t297, 460);\n    t298 = (peek(V, 452) + peek(V, 454));\n    poke(V, t298, 461);\n    t299 = (peek(V, 452) - peek(V, 454));\n    poke(V, t299, 462);\n    t300 = (peek(V, 455) + peek(V, 457));\n    poke(V, t300, 463);\n    t301 = (peek(V, 455) - peek(V, 457));\n    poke(V, t301, 464);\n    t302 = (peek(V, 456) + peek(V, 458));\n    poke(V, t302, 465);\n    t303 = (peek(V, 456) - peek(V, 458));\n    poke(V, t303, 466);\n    t304 = trunc(peek(V, 94) + 0.00001);\n    t305 = (peek(V, 459) + peek(V, 463));\n    poke(M, t305, t304);\n    t306 = trunc(peek(V, 94) + 4 + 0.00001);\n    t307 = (peek(V, 459) - peek(V, 463));\n    poke(M, t307, t306);\n    t308 = trunc(peek(V, 94) + 1 + 0.00001);\n    t309 = (peek(V, 461) + peek(V, 465));\n    poke(M, t309, t308);\n    t310 = trunc(peek(V, 94) + 5 + 0.00001);\n    t311 = (peek(V, 461) - peek(V, 465));\n    poke(M, t311, t310);\n    t312 = trunc(peek(V, 94) + 2 + 0.00001);\n    t313 = (peek(V, 460) + peek(V, 464));\n    poke(M, t313, t312);\n    t314 = trunc(peek(V, 94) + 6 + 0.00001);\n    t315 = (peek(V, 460) - peek(V, 464));\n    poke(M, t315, t314);\n    t316 = trunc(peek(V, 94) + 3 + 0.00001);\n    t317 = (peek(V, 462) + peek(V, 466));\n    poke(M, t317, t316);\n    t318 = trunc(peek(V, 94) + 7 + 0.00001);\n    t319 = (peek(V, 462) - peek(V, 466));\n    poke(M, t319, t318);\n    t320 = (peek(V, 440) * 0.35355339);\n    poke(V, t320, 440);\n    t321 = (peek(V, 441) * 0.35355339);\n    poke(V, t321, 441);\n    t322 = peek(V, 93);\n    poke(V, t322, 442);\n    poke(V, 0, 108);\n    t323 = min(1048576, trunc(8));\n    for (t324 = 0; t324 < t323; t324 += 1) {\n      t325 = peek(M, trunc(peek(V, 442) + 0.00001));\n      poke(V, t325, 415);\n      t326 = peek(M, trunc(peek(V, 442) + 2 + 0.00001));\n      poke(V, t326, 417);\n      t327 = trunc(peek(V, 415) + peek(V, 417) + 0.00001);\n      t328 = (((peek(M, trunc(peek(V, 94) + peek(V, 108) + 0.00001)) * 0.35355339) + (peek(V, 440) * peek(M, trunc(peek(V, 95) + peek(V, 108) + 0.00001)))) + (peek(V, 441) * peek(M, trunc(peek(V, 95) + (8 + peek(V, 108)) + 0.00001))));\n      poke(M, t328, t327);\n      t329 = (peek(V, 417) + 1);\n      poke(V, t329, 417);\n      if ((abs((peek(V, 417) >= peek(M, trunc(peek(V, 442) + 1 + 0.00001)) ? 1 : 0)) >= 0.00001)) {\n        poke(V, 0, 417);\n      }\n      t330 = trunc(peek(V, 442) + 2 + 0.00001);\n      t331 = peek(V, 417);\n      poke(M, t331, t330);\n      t332 = peek(V, 92);\n      t333 = (peek(V, 442) + t332);\n      poke(V, t333, 442);\n      t334 = (peek(V, 108) + 1);\n      poke(V, t334, 108);\n    }\n    t335 = peek(V, 334);\n    t336 = (peek(V, 439) * t335);\n    poke(V, t336, 439);\n    t337 = peek(V, 334);\n    t338 = (peek(V, 438) * t337);\n    poke(V, t338, 438);\n  }\n  t339 = (0.5 * (peek(V, 439) + peek(V, 438)));\n  poke(V, t339, 467);\n  if ((abs((peek(V, 163) > 0 ? 1 : 0)) >= 0.00001)) {\n    t340 = ((((peek(V, 430) * peek(V, 162)) + (peek(V, 467) * peek(V, 161))) + (peek(V, 435) * peek(V, 160))) * peek(V, 370));\n    poke(V, t340, 468);\n    t341 = (peek(V, 468) - max((-1), min(1, peek(V, 468))));\n    poke(V, t341, 469);\n    t342 = (peek(V, 343) * ((peek(V, 313) + peek(V, 469)) - peek(V, 312)));\n    poke(V, t342, 313);\n    t343 = peek(V, 469);\n    poke(V, t343, 312);\n  }\n  else {\n    poke(V, 0, 313);\n  }\n  t344 = (((peek(V, 313) * peek(V, 373)) * peek(V, 158)) + (peek(V, 408) * peek(V, 166)));\n  poke(V, t344, 470);\n  t345 = ((((peek(V, 410) * peek(V, 157)) + (peek(V, 432) * peek(V, 156))) + (peek(V, 439) * peek(V, 155))) + peek(V, 470));\n  poke(V, t345, 471);\n  t346 = ((((peek(V, 409) * peek(V, 157)) + (peek(V, 431) * peek(V, 156))) + (peek(V, 438) * peek(V, 155))) + peek(V, 470));\n  poke(V, t346, 472);\n  t347 = (peek(V, 341) * ((peek(V, 473) + peek(V, 471)) - peek(V, 474)));\n  poke(V, t347, 473);\n  t348 = peek(V, 471);\n  poke(V, t348, 474);\n  t349 = peek(V, 473);\n  poke(V, t349, 471);\n  t350 = (peek(V, 341) * ((peek(V, 475) + peek(V, 472)) - peek(V, 476)));\n  poke(V, t350, 475);\n  t351 = peek(V, 472);\n  poke(V, t351, 476);\n  t352 = peek(V, 475);\n  poke(V, t352, 472);\n  t353 = (peek(V, 342) * (peek(V, 471) - peek(V, 477)));\n  t354 = (peek(V, 477) + t353);\n  poke(V, t354, 477);\n  t355 = peek(V, 477);\n  poke(V, t355, 471);\n  t356 = (peek(V, 342) * (peek(V, 472) - peek(V, 478)));\n  t357 = (peek(V, 478) + t356);\n  poke(V, t357, 478);\n  t358 = peek(V, 478);\n  poke(V, t358, 472);\n  t359 = (peek(V, 114) + 15);\n  poke(V, t359, 390);\n  t360 = (((((peek(M, trunc(peek(V, 390) + 0.00001)) * peek(V, 471)) + (peek(M, trunc(peek(V, 390) + 1 + 0.00001)) * peek(V, 479))) + (peek(M, trunc(peek(V, 390) + 2 + 0.00001)) * peek(V, 480))) - (peek(M, trunc(peek(V, 390) + 3 + 0.00001)) * peek(V, 481))) - (peek(M, trunc(peek(V, 390) + 4 + 0.00001)) * peek(V, 482)));\n  poke(V, t360, 483);\n  t361 = peek(V, 479);\n  poke(V, t361, 480);\n  t362 = peek(V, 471);\n  poke(V, t362, 479);\n  t363 = peek(V, 481);\n  poke(V, t363, 482);\n  t364 = peek(V, 483);\n  poke(V, t364, 481);\n  t365 = peek(V, 483);\n  poke(V, t365, 471);\n  t366 = (((((peek(M, trunc(peek(V, 390) + 0.00001)) * peek(V, 472)) + (peek(M, trunc(peek(V, 390) + 1 + 0.00001)) * peek(V, 484))) + (peek(M, trunc(peek(V, 390) + 2 + 0.00001)) * peek(V, 485))) - (peek(M, trunc(peek(V, 390) + 3 + 0.00001)) * peek(V, 486))) - (peek(M, trunc(peek(V, 390) + 4 + 0.00001)) * peek(V, 487)));\n  poke(V, t366, 483);\n  t367 = peek(V, 484);\n  poke(V, t367, 485);\n  t368 = peek(V, 472);\n  poke(V, t368, 484);\n  t369 = peek(V, 486);\n  poke(V, t369, 487);\n  t370 = peek(V, 483);\n  poke(V, t370, 486);\n  t371 = peek(V, 483);\n  poke(V, t371, 472);\n  t372 = (peek(V, 114) + 20);\n  poke(V, t372, 390);\n  t373 = (((((peek(M, trunc(peek(V, 390) + 0.00001)) * peek(V, 471)) + (peek(M, trunc(peek(V, 390) + 1 + 0.00001)) * peek(V, 488))) + (peek(M, trunc(peek(V, 390) + 2 + 0.00001)) * peek(V, 489))) - (peek(M, trunc(peek(V, 390) + 3 + 0.00001)) * peek(V, 490))) - (peek(M, trunc(peek(V, 390) + 4 + 0.00001)) * peek(V, 491)));\n  poke(V, t373, 483);\n  t374 = peek(V, 488);\n  poke(V, t374, 489);\n  t375 = peek(V, 471);\n  poke(V, t375, 488);\n  t376 = peek(V, 490);\n  poke(V, t376, 491);\n  t377 = peek(V, 483);\n  poke(V, t377, 490);\n  t378 = peek(V, 483);\n  poke(V, t378, 471);\n  t379 = (((((peek(M, trunc(peek(V, 390) + 0.00001)) * peek(V, 472)) + (peek(M, trunc(peek(V, 390) + 1 + 0.00001)) * peek(V, 492))) + (peek(M, trunc(peek(V, 390) + 2 + 0.00001)) * peek(V, 493))) - (peek(M, trunc(peek(V, 390) + 3 + 0.00001)) * peek(V, 494))) - (peek(M, trunc(peek(V, 390) + 4 + 0.00001)) * peek(V, 495)));\n  poke(V, t379, 483);\n  t380 = peek(V, 492);\n  poke(V, t380, 493);\n  t381 = peek(V, 472);\n  poke(V, t381, 492);\n  t382 = peek(V, 494);\n  poke(V, t382, 495);\n  t383 = peek(V, 483);\n  poke(V, t383, 494);\n  t384 = peek(V, 483);\n  poke(V, t384, 472);\n  t385 = ((0.5 * (peek(V, 471) + peek(V, 472))) * peek(V, 348));\n  poke(V, t385, 496);\n  t386 = (((0.5 * (peek(V, 471) - peek(V, 472))) * peek(V, 377)) * peek(V, 348));\n  poke(V, t386, 497);\n  t387 = (peek(V, 496) + peek(V, 497));\n  poke(V, t387, 471);\n  t388 = (peek(V, 496) - peek(V, 497));\n  poke(V, t388, 472);\n  t389 = abs(peek(V, 471));\n  poke(V, t389, 498);\n  if ((abs((peek(V, 498) > 0.9 ? 1 : 0)) >= 0.00001)) {\n    t390 = (peek(V, 498) - 0.9);\n    poke(V, t390, 499);\n    t391 = peek(V, 471);\n    t392 = ((t391 > 0 ? 1 : (t391 < 0 ? -1 : 0)) * (0.9 + ((0.1 * peek(V, 499)) / (0.1 + peek(V, 499)))));\n    poke(V, t392, 471);\n  }\n  t393 = abs(peek(V, 472));\n  poke(V, t393, 498);\n  if ((abs((peek(V, 498) > 0.9 ? 1 : 0)) >= 0.00001)) {\n    t394 = (peek(V, 498) - 0.9);\n    poke(V, t394, 499);\n    t395 = peek(V, 472);\n    t396 = ((t395 > 0 ? 1 : (t395 < 0 ? -1 : 0)) * (0.9 + ((0.1 * peek(V, 499)) / (0.1 + peek(V, 499)))));\n    poke(V, t396, 472);\n  }\n  t397 = (((peek(V, 391) * peek(V, 375)) + (peek(V, 471) * peek(V, 374))) * peek(V, 376));\n  poke(V, t397, 388);\n  t398 = (((peek(V, 392) * peek(V, 375)) + (peek(V, 472) * peek(V, 374))) * peek(V, 376));\n  poke(V, t398, 389);\n  t399 = abs(peek(V, 471));\n  poke(V, t399, 498);\n  t400 = ((abs((peek(V, 498) > peek(V, 500) ? 1 : 0)) >= 0.00001) ? peek(V, 498) : (peek(V, 500) * peek(V, 387)));\n  poke(V, t400, 500);\n  t401 = abs(peek(V, 472));\n  poke(V, t401, 498);\n  t402 = ((abs((peek(V, 498) > peek(V, 501) ? 1 : 0)) >= 0.00001) ? peek(V, 498) : (peek(V, 501) * peek(V, 387)));\n  poke(V, t402, 501);\n  t403 = abs(peek(V, 467));\n  poke(V, t403, 498);\n  t404 = ((abs((peek(V, 498) > peek(V, 502) ? 1 : 0)) >= 0.00001) ? peek(V, 498) : (peek(V, 502) * peek(V, 387)));\n  poke(V, t404, 502);\nout1 = peek(V, 388);\nout2 = peek(V, 389);\n",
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
    "name": "Reverberator.js",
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
