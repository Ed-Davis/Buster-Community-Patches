{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 8,
      "minor": 6,
      "revision": 4,
      "architecture": "x64",
      "modernui": 1
    },
    "classnamespace": "box",
    "rect": [
      60.0,
      60.0,
      1525.0,
      920.0
    ],
    "bglocked": 0,
    "openinpresentation": 0,
    "default_fontsize": 12.0,
    "default_fontname": "Arial",
    "gridonopen": 1,
    "gridsize": [
      10.0,
      10.0
    ],
    "toolbarvisible": 1,
    "enablehscroll": 1,
    "enablevscroll": 1,
    "boxes": [
      {
        "box": {
          "id": "obj-1",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            12.0,
            1200.0,
            38.0
          ],
          "text": "B U S T E R  /  MAX–MSP DSP STUDY",
          "fontsize": 27.0,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-2",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            30.0,
            54.0,
            1300.0,
            22.0
          ],
          "text": "Ed Davis / Skootaman • Community starter patch • 26 Dec 2026 • MIT • No external objects besides standard Gen",
          "fontsize": 13.0
        }
      },
      {
        "box": {
          "id": "obj-3",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            90.0,
            420.0,
            23.0
          ],
          "text": "01  SOURCE — audio starts OFF",
          "fontsize": 15.0,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-4",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            115.0,
            420.0,
            43.0
          ],
          "text": "1. Choose a source; 2. click speaker for DSP; 3. enable monitor at low volume.",
          "linecount": 2
        }
      },
      {
        "box": {
          "id": "obj-5",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            28.0,
            160.0,
            215.0,
            22.0
          ],
          "outlettype": [
            "int",
            "",
            ""
          ],
          "items": [
            "Off",
            ",",
            "Demo: 110 Hz sine",
            ",",
            "Live ADC 1 / 2"
          ]
        }
      },
      {
        "box": {
          "id": "obj-6",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            260.0,
            160.0,
            78.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-7",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            29.0,
            204.0,
            84.0,
            22.0
          ],
          "text": "cycle~ 110",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-8",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            29.0,
            235.0,
            84.0,
            22.0
          ],
          "text": "*~ 0.35",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-9",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            160.0,
            204.0,
            74.0,
            22.0
          ],
          "text": "adc~ 1 2",
          "outlettype": [
            "signal",
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            29.0,
            280.0,
            100.0,
            22.0
          ],
          "text": "selector~ 2",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-11",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            160.0,
            280.0,
            100.0,
            22.0
          ],
          "text": "selector~ 2",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-12",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            320.0,
            400.0,
            24.0
          ],
          "text": "02  WAG / SNIFF",
          "fontsize": 15.0,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-13",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            345.0,
            405.0,
            20.0
          ],
          "text": "Stereo level → envelope; sine LFO → bipolar movement."
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            370.0,
            125.0,
            22.0
          ],
          "text": "gen~",
          "outlettype": [
            "signal",
            "signal"
          ],
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 8,
              "minor": 6,
              "revision": 4,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "dsp.gen",
            "rect": [
              60.0,
              60.0,
              960.0,
              750.0
            ],
            "bglocked": 0,
            "openinpresentation": 0,
            "default_fontsize": 12.0,
            "default_fontname": "Arial",
            "gridonopen": 1,
            "gridsize": [
              10.0,
              10.0
            ],
            "toolbarvisible": 1,
            "enablehscroll": 1,
            "enablevscroll": 1,
            "boxes": [
              {
                "box": {
                  "id": "obj-1",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    30.0,
                    25.0,
                    55.0,
                    22.0
                  ],
                  "text": "in 1",
                  "outlettype": [
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-2",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    125.0,
                    25.0,
                    55.0,
                    22.0
                  ],
                  "text": "in 2",
                  "outlettype": [
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-3",
                  "maxclass": "codebox",
                  "numinlets": 2,
                  "numoutlets": 2,
                  "patching_rect": [
                    30.0,
                    70.0,
                    880.0,
                    585.0
                  ],
                  "outlettype": [
                    "",
                    ""
                  ],
                  "code": "// WAG + SNIFF | stereo level detector and a free-running sine LFO.\r\n// Adapted from Ed Davis's Buster modulation design, MIT, 2026.\r\nParam wagRate(0.8, min=0.05, max=15);\r\nParam sniffAttack(10, min=1, max=1000);\r\nParam sniffRelease(180, min=5, max=3000);\r\nHistory wagPhase(0);\r\nHistory envelope(0);\r\ns = max(samplerate, 1000);\r\nloud = clamp(max(abs(in1), abs(in2)), 0, 1);\r\nattackK = 1 - exp(-1000 / (s * sniffAttack));\r\nreleaseK = 1 - exp(-1000 / (s * sniffRelease));\r\nk = releaseK;\r\nif (loud > envelope) { k = attackK; }\r\nenvNew = envelope + k * (loud - envelope);\r\nwagNew = wagPhase + wagRate / s;\r\nwagNew = wagNew - floor(wagNew);\r\nout1 = sin(wagPhase * 6.28318530718);\r\nout2 = envNew;\r\nwagPhase = wagNew;\r\nenvelope = envNew;\r\n",
                  "fontname": "Arial",
                  "fontsize": 11.0
                }
              },
              {
                "box": {
                  "id": "obj-4",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    30.0,
                    680.0,
                    55.0,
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
                    125.0,
                    680.0,
                    55.0,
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
                  ],
                  "hidden": 0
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
                  ],
                  "hidden": 0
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
                  ],
                  "hidden": 0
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
                  ],
                  "hidden": 0
                }
              }
            ]
          },
          "varname": "wag_sniff"
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            413.0,
            400.0,
            24.0
          ],
          "text": "03  TOYS / TREATS / CHEWER",
          "fontsize": 15.0,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            438.0,
            410.0,
            20.0
          ],
          "text": "Parallel A ↔ serial B; parity split; FM; distortion."
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "newobj",
          "numinlets": 4,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            465.0,
            200.0,
            22.0
          ],
          "text": "gen~",
          "outlettype": [
            "signal",
            "signal"
          ],
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 8,
              "minor": 6,
              "revision": 4,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "dsp.gen",
            "rect": [
              60.0,
              60.0,
              960.0,
              750.0
            ],
            "bglocked": 0,
            "openinpresentation": 0,
            "default_fontsize": 12.0,
            "default_fontname": "Arial",
            "gridonopen": 1,
            "gridsize": [
              10.0,
              10.0
            ],
            "toolbarvisible": 1,
            "enablehscroll": 1,
            "enablevscroll": 1,
            "boxes": [
              {
                "box": {
                  "id": "obj-1",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    30.0,
                    25.0,
                    55.0,
                    22.0
                  ],
                  "text": "in 1",
                  "outlettype": [
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-2",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    125.0,
                    25.0,
                    55.0,
                    22.0
                  ],
                  "text": "in 2",
                  "outlettype": [
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-3",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    220.0,
                    25.0,
                    55.0,
                    22.0
                  ],
                  "text": "in 3",
                  "outlettype": [
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-4",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    315.0,
                    25.0,
                    55.0,
                    22.0
                  ],
                  "text": "in 4",
                  "outlettype": [
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-5",
                  "maxclass": "codebox",
                  "numinlets": 4,
                  "numoutlets": 2,
                  "patching_rect": [
                    30.0,
                    70.0,
                    880.0,
                    585.0
                  ],
                  "outlettype": [
                    "",
                    ""
                  ],
                  "code": "// TOYS, TREATS & CHEWER | Buster educational stereo core\r\n// Port of curves and signal flow from Shapers.h and Buster.cpp.\r\n// Copyright (c) 2026 Ed Davis (Skootaman), MIT.\r\n// See LICENSE.txt for full notice. No oversampling in this starter.\r\nsbSign(x) { \r\n    sg = 1;\r\n    if (x < 0) { sg = -1; }\r\n    return sg;\r\n}\r\nsbKnee(x, a) {\r\n    m = abs(x);\r\n    u = clamp(m-a, 0, 2*(1-a));\r\n    return sbSign(x) * (min(m,2-a) - u*u/(4*(1-a)));\r\n}\r\nsbSat(x) {\r\n    v = clamp(x, -3, 3);\r\n    z = v*v;\r\n    return v*(27+z)/(27+9*z);\r\n}\r\nsbParallel(x) {\r\n    v = clamp(x*0.6, -6.6, 6.6);\r\n    m = abs(v);\r\n    y = 5*m;\r\n    y = y - 12.000*max(0.8333*m-0.5000,0);\r\n    y = y + 17.647*max(0.5743*m-1.0338,0);\r\n    y = y - 27.777*max(0.3768*m-1.1281,0);\r\n    y = y + 36.363*max(0.2673*m-1.0907,0);\r\n    y = y - 21.428*max(0.2829*m-1.5446,0);\r\n    return sbSign(v)*y/3;\r\n}\r\nsbSerial(x) {\r\n    v = x;\r\n    v = v - 2*sbKnee(v,0.6);\r\n    v = v - 2*sbKnee(v,0.6);\r\n    v = v - 2*sbKnee(v,0.6);\r\n    v = v - 2*sbKnee(v,0.6);\r\n    v = v - 2*sbKnee(v,0.6);\r\n    v = v - 2*sbKnee(v,0.6);\r\n    return v*1.4;\r\n}\r\nsbTriangle(x) {\r\n    t = (x+1)*0.25;\r\n    return 1 - 4*abs(t-floor(t)-0.5);\r\n}\r\nsbToy(kind, x, tilt) {\r\n    v = x+tilt;\r\n    y = sbParallel(v);\r\n    if (kind == 1) { y = sbSerial(v); }\r\n    if (kind == 2) { y = sbTriangle(v); }\r\n    if (kind == 3) { y = sin(v*1.57079632679); }\r\n    if (kind == 4) { y = 2*v/(1+v*v); }\r\n    if (kind == 5) { y = sbTriangle(abs(v)*2-1); }\r\n    if (kind == 6) { y = v; }\r\n    return y;\r\n}\r\nsbParity(kind, x, tilt, odd, even) {\r\n    p = sbToy(kind,x,tilt);\r\n    n = sbToy(kind,-x,tilt);\r\n    fo = 0.5*(p-n);\r\n    fe = 0.5*(p+n);\r\n    return fo*(odd+sbSign(x)*even)+fe;\r\n}\r\nsbChew(x, drive, amount, typ) {\r\n    d = x*drive;\r\n    y = sbSat(d);\r\n    if (typ == 1) { y = clamp(d,-1,1); }\r\n    if (typ == 2) { y = sbSat(3*d+1.1*abs(d)); }\r\n    return x + amount*(y-x);\r\n}\r\nsbTreats(x, pk, h2, h3, h4, h5) {\r\n    q = clamp(x/max(0.001,pk),-1,1);\r\n    z = q*q;\r\n    return pk*(h2*(2*z-1)+h3*q*(4*z-3)+h4*(8*z*(z-1)+1)+h5*q*(z*(16*z-20)+5));\r\n}\r\nsbWet(x,gA,gB,tA,tB,kindA,kindB,b,signB,odd,even,extra,pk,h2,h3,h4,h5,drive,chew,order,typ) {\r\n    v = x;\r\n    if (order == 0) { v = sbChew(x,drive,chew,typ); }\r\n    a = sbParity(kindA,v*gA+extra,tA,odd,even)-sbToy(kindA,0,tA);\r\n    z = sbParity(kindB,v*gB+extra,tB,odd,even)-sbToy(kindB,0,tB);\r\n    // Dry feed replaces the complete fold path, just as in Buster.\r\n    if (kindA == 6) { a = v; }\r\n    if (kindB == 6) { z = v; }\r\n    wet = a*(1-b)+z*b*signB+sbTreats(x,pk,h2,h3,h4,h5);\r\n    if (order == 1) { wet = sbChew(wet,drive,chew,typ); }\r\n    if (order == 2) { wet = (wet+chew*sbChew(x,drive,1,typ))/(1+0.5*chew); }\r\n    return clamp(wet,-12,12);\r\n}\r\nParam foldAmount(0.6,min=0,max=1);\r\nParam foldTrimA(0,min=-1,max=1);\r\nParam foldTrimB(0,min=-1,max=1);\r\nParam headTiltA(0,min=-1,max=1);\r\nParam headTiltB(0,min=-1,max=1);\r\nParam toyShapeA(0,min=0,max=6);\r\nParam toyShapeB(1,min=0,max=6);\r\nParam blendAmount(0.5,min=0,max=1);\r\nParam oddAmount(1,min=0,max=1);\r\nParam evenAmount(0,min=0,max=1);\r\nParam rollOver(0,min=0,max=1);\r\nParam wagFold(0,min=-1,max=1);\r\nParam sniffFold(0,min=-1,max=1);\r\nParam wagBlend(0,min=-1,max=1);\r\nParam sniffBlend(0,min=-1,max=1);\r\nParam fmFrequency(110,min=0.05,max=2000);\r\nParam fmShapeAmount(0,min=0,max=1);\r\nParam fmFoldAmount(0,min=0,max=1);\r\nParam fmBlendAmount(0,min=0,max=1);\r\nParam biteAmount(0.15,min=0,max=1);\r\nParam chewMix(0,min=0,max=1);\r\nParam chewOrder(1,min=0,max=2);\r\nParam chewType(0,min=0,max=2);\r\nParam treat2(0,min=0,max=1);\r\nParam treat3(0,min=0,max=1);\r\nParam treat4(0,min=0,max=1);\r\nParam treat5(0,min=0,max=1);\r\nHistory fmPhase(0);\r\nHistory peak(0);\r\nHistory foldSmooth(0.6);\r\nHistory blendSmooth(0.5);\r\nHistory chewSmooth(0);\r\nHistory presence(0);\r\n// Shared modulation and stereo peak detector. The internal FM oscillator\r\n// is additive at the folder input, multiplies fold gain, and moves blend.\r\ns = max(samplerate,1000);\r\ndryL = clamp(in1,-2,2);\r\ndryR = clamp(in2,-2,2);\r\nwag = clamp(in3,-1,1);\r\nsniff = clamp(in4,0,1);\r\nloud = max(abs(dryL),abs(dryR));\r\npk = max(loud, peak*exp(-1/(0.12*s)));\r\npresent = clamp(loud*500-0.25,0,1);\r\ngateK = 1-exp(-1/(0.04*s));\r\nif (present > presence) { gateK = 0.05; }\r\ngateNew = presence+gateK*(present-presence);\r\nsmoothK = 1-exp(-1/(0.008*s));\r\nfs = foldSmooth+smoothK*(foldAmount-foldSmooth);\r\nbs = blendSmooth+smoothK*(blendAmount-blendSmooth);\r\ncs = chewSmooth+smoothK*(chewMix-chewSmooth);\r\nmodFold = fs + wag*wagFold + sniff*sniffFold;\r\nfm = sin(fmPhase*6.28318530718);\r\nfmNext = fmPhase+fmFrequency/s;\r\nfmNext = fmNext-floor(fmNext);\r\nextra = 2.5*fmShapeAmount*fmShapeAmount*fm*gateNew;\r\nthrough = 1 + 2*fmFoldAmount*fm;\r\ngA = pow(10,clamp(modFold+foldTrimA,0,1))*through;\r\ngB = pow(10,clamp(modFold+foldTrimB,0,1))*through;\r\nshare = 1/sqrt(clamp(oddAmount*oddAmount+evenAmount*evenAmount,1,2));\r\nodd = oddAmount*share;\r\neven = evenAmount*share;\r\nb = clamp(bs+wag*wagBlend+sniff*sniffBlend+0.5*fmBlendAmount*fm,0,1);\r\nsignB = 1;\r\nif (rollOver >= 0.5) { signB = -1; }\r\nkindA = floor(toyShapeA+0.5);\r\nkindB = floor(toyShapeB+0.5);\r\nord = floor(chewOrder+0.5);\r\ntyp = floor(chewType+0.5);\r\ndrive = pow(10,1.7*biteAmount);\r\nout1 = sbWet(dryL,gA,gB,2*headTiltA,2*headTiltB,kindA,kindB,b,signB,odd,even,extra,pk,treat2,treat3,treat4,treat5,drive,cs,ord,typ);\r\nout2 = sbWet(dryR,gA,gB,2*headTiltA,2*headTiltB,kindA,kindB,b,signB,odd,even,extra,pk,treat2,treat3,treat4,treat5,drive,cs,ord,typ);\r\nfmPhase = fmNext;\r\npeak = pk;\r\npresence = gateNew;\r\nfoldSmooth = fs;\r\nblendSmooth = bs;\r\nchewSmooth = cs;\r\n",
                  "fontname": "Arial",
                  "fontsize": 11.0
                }
              },
              {
                "box": {
                  "id": "obj-6",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    30.0,
                    680.0,
                    55.0,
                    22.0
                  ],
                  "text": "out 1"
                }
              },
              {
                "box": {
                  "id": "obj-7",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    125.0,
                    680.0,
                    55.0,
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
                    "obj-5",
                    0
                  ],
                  "hidden": 0
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-2",
                    0
                  ],
                  "destination": [
                    "obj-5",
                    1
                  ],
                  "hidden": 0
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-3",
                    0
                  ],
                  "destination": [
                    "obj-5",
                    2
                  ],
                  "hidden": 0
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    0
                  ],
                  "destination": [
                    "obj-5",
                    3
                  ],
                  "hidden": 0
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
                  ],
                  "hidden": 0
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    1
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "hidden": 0
                }
              }
            ]
          },
          "varname": "toys_treats_chewer"
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            506.0,
            390.0,
            24.0
          ],
          "text": "04  GROOM / MIX / LEASH",
          "fontsize": 15.0,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            532.0,
            390.0,
            20.0
          ],
          "text": "DC removal → LP/BP/HP → dry/wet → output → limiter."
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "newobj",
          "numinlets": 4,
          "numoutlets": 2,
          "patching_rect": [
            28.0,
            559.0,
            200.0,
            22.0
          ],
          "text": "gen~",
          "outlettype": [
            "signal",
            "signal"
          ],
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 8,
              "minor": 6,
              "revision": 4,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "dsp.gen",
            "rect": [
              60.0,
              60.0,
              960.0,
              750.0
            ],
            "bglocked": 0,
            "openinpresentation": 0,
            "default_fontsize": 12.0,
            "default_fontname": "Arial",
            "gridonopen": 1,
            "gridsize": [
              10.0,
              10.0
            ],
            "toolbarvisible": 1,
            "enablehscroll": 1,
            "enablevscroll": 1,
            "boxes": [
              {
                "box": {
                  "id": "obj-1",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    30.0,
                    25.0,
                    55.0,
                    22.0
                  ],
                  "text": "in 1",
                  "outlettype": [
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-2",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    125.0,
                    25.0,
                    55.0,
                    22.0
                  ],
                  "text": "in 2",
                  "outlettype": [
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-3",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    220.0,
                    25.0,
                    55.0,
                    22.0
                  ],
                  "text": "in 3",
                  "outlettype": [
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-4",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    315.0,
                    25.0,
                    55.0,
                    22.0
                  ],
                  "text": "in 4",
                  "outlettype": [
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-5",
                  "maxclass": "codebox",
                  "numinlets": 4,
                  "numoutlets": 2,
                  "patching_rect": [
                    30.0,
                    70.0,
                    880.0,
                    585.0
                  ],
                  "outlettype": [
                    "",
                    ""
                  ],
                  "code": "// GROOM -> MIX -> OUTPUT -> LEASH (stereo)\r\n// Buster-inspired DC removal and simple stable TPT state-variable filter.\r\n// Original Buster Leash kneeClip formula, Copyright 2026 Ed Davis, MIT.\r\nsbLeash(x) {\r\n    m=abs(x);\r\n    u=clamp(m-0.8,0,0.4);\r\n    sign=1;\r\n    if (x<0) { sign=-1; }\r\n    return sign*(min(m,1.2)-u*u/0.8);\r\n}\r\nParam groomMode(0,min=0,max=3);\r\nParam cutoffHz(8000,min=20,max=18000);\r\nParam whistle(0,min=0,max=1);\r\nParam wetMix(0.7,min=0,max=1);\r\nParam outputDb(-12,min=-60,max=0);\r\nHistory dcl(0);\r\nHistory dcr(0);\r\nHistory ic1l(0);\r\nHistory ic2l(0);\r\nHistory ic1r(0);\r\nHistory ic2r(0);\r\nHistory mixSmooth(0.7);\r\nHistory gainSmooth(0.25);\r\n// Inputs 1/2 wet; 3/4 original dry.\r\ns=max(samplerate,1000);\r\ndcK=1-exp(-6.28318530718*10/s);\r\nnewDcl=dcl+dcK*(in1-dcl);\r\nnewDcr=dcr+dcK*(in2-dcr);\r\nwl=in1-newDcl;\r\nwr=in2-newDcr;\r\ng=tan(3.14159265359*clamp(cutoffHz,20,min(18000,0.40*s))/s);\r\nq=0.707+whistle*2.293;\r\nr=1/q;\r\na1=1/(1+g*(g+r));\r\na2=g*a1;\r\na3=g*a2;\r\nv3l=wl-ic2l;\r\nv1l=a1*ic1l+a2*v3l;\r\nv2l=ic2l+a2*ic1l+a3*v3l;\r\nv3r=wr-ic2r;\r\nv1r=a1*ic1r+a2*v3r;\r\nv2r=ic2r+a2*ic1r+a3*v3r;\r\nhl=wl-r*v1l-v2l;\r\nhr=wr-r*v1r-v2r;\r\nmode=floor(groomMode+0.5);\r\nif (mode==1) { wl=v2l; wr=v2r; }\r\nif (mode==2) { wl=v1l; wr=v1r; }\r\nif (mode==3) { wl=hl; wr=hr; }\r\nk=1-exp(-1/(0.012*s));\r\nmx=mixSmooth+k*(wetMix-mixSmooth);\r\ngain=gainSmooth+k*(pow(10,outputDb/20)-gainSmooth);\r\nout1=sbLeash((in3*(1-mx)+wl*mx)*gain);\r\nout2=sbLeash((in4*(1-mx)+wr*mx)*gain);\r\ndcl=newDcl;\r\ndcr=newDcr;\r\nic1l=2*v1l-ic1l;\r\nic2l=2*v2l-ic2l;\r\nic1r=2*v1r-ic1r;\r\nic2r=2*v2r-ic2r;\r\nmixSmooth=mx;\r\ngainSmooth=gain;\r\n",
                  "fontname": "Arial",
                  "fontsize": 11.0
                }
              },
              {
                "box": {
                  "id": "obj-6",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    30.0,
                    680.0,
                    55.0,
                    22.0
                  ],
                  "text": "out 1"
                }
              },
              {
                "box": {
                  "id": "obj-7",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    125.0,
                    680.0,
                    55.0,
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
                    "obj-5",
                    0
                  ],
                  "hidden": 0
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-2",
                    0
                  ],
                  "destination": [
                    "obj-5",
                    1
                  ],
                  "hidden": 0
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-3",
                    0
                  ],
                  "destination": [
                    "obj-5",
                    2
                  ],
                  "hidden": 0
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    0
                  ],
                  "destination": [
                    "obj-5",
                    3
                  ],
                  "hidden": 0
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
                  ],
                  "hidden": 0
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    1
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "hidden": 0
                }
              }
            ]
          },
          "varname": "groom_mix_leash"
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            29.0,
            602.0,
            410.0,
            24.0
          ],
          "text": "05  MONITOR  |  muted at startup",
          "fontsize": 15.0,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            30.0,
            636.0,
            24.0,
            24.0
          ],
          "outlettype": [
            "int"
          ]
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            65.0,
            636.0,
            90.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            29.0,
            674.0,
            73.0,
            22.0
          ],
          "text": "$1 40",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            29.0,
            709.0,
            74.0,
            22.0
          ],
          "text": "line~ 0.",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            160.0,
            709.0,
            40.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            225.0,
            709.0,
            40.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-28",
          "maxclass": "ezdac~",
          "numinlets": 2,
          "numoutlets": 0,
          "patching_rect": [
            165.0,
            766.0,
            60.0,
            60.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "meter~",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            278.0,
            704.0,
            14.0,
            118.0
          ],
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "meter~",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            296.0,
            704.0,
            14.0,
            118.0
          ],
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "obj-31",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            835.0,
            400.0,
            20.0
          ],
          "text": "Speaker = DSP. Toggle = monitor on/off."
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "scope~",
          "numinlets": 2,
          "numoutlets": 0,
          "patching_rect": [
            305.0,
            701.0,
            110.0,
            118.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            90.0,
            340.0,
            24.0
          ],
          "text": "TOYS / FOLD & HARMONICS",
          "fontsize": 15.0,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-34",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            123.0,
            162.0,
            20.0
          ],
          "text": "Fold  0–1",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            123.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            123.0,
            132.0,
            22.0
          ],
          "text": "prepend foldAmount",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            145.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0.6",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            167.0,
            162.0,
            20.0
          ],
          "text": "A Fold trim  −1…1",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            167.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            167.0,
            132.0,
            22.0
          ],
          "text": "prepend foldTrimA",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            189.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            211.0,
            162.0,
            20.0
          ],
          "text": "B Fold trim  −1…1",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-43",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            211.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-44",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            211.0,
            132.0,
            22.0
          ],
          "text": "prepend foldTrimB",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-45",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            233.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-46",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            255.0,
            162.0,
            20.0
          ],
          "text": "Head Tilt A  −1…1",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            255.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-48",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            255.0,
            132.0,
            22.0
          ],
          "text": "prepend headTiltA",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            277.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-50",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            299.0,
            162.0,
            20.0
          ],
          "text": "Head Tilt B  −1…1",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-51",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            299.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-52",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            299.0,
            132.0,
            22.0
          ],
          "text": "prepend headTiltB",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-53",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            321.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            343.0,
            162.0,
            20.0
          ],
          "text": "Toy A  0–6",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-55",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            343.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "minimum": 0,
          "maximum": 6,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-56",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            343.0,
            132.0,
            22.0
          ],
          "text": "prepend toyShapeA",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-57",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            365.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-58",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            387.0,
            162.0,
            20.0
          ],
          "text": "Toy B  0–6",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-59",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            387.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "minimum": 0,
          "maximum": 6,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-60",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            387.0,
            132.0,
            22.0
          ],
          "text": "prepend toyShapeB",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            409.0,
            100.0,
            22.0
          ],
          "text": "loadmess 1",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-62",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            431.0,
            162.0,
            20.0
          ],
          "text": "Blend  A→B",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            431.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-64",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            431.0,
            132.0,
            22.0
          ],
          "text": "prepend blendAmount",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            453.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0.5",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            475.0,
            162.0,
            20.0
          ],
          "text": "Roll Over  0/1",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            475.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-68",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            475.0,
            132.0,
            22.0
          ],
          "text": "prepend rollOver",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            497.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-70",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            519.0,
            162.0,
            20.0
          ],
          "text": "Odd  0–1",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-71",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            519.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-72",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            519.0,
            132.0,
            22.0
          ],
          "text": "prepend oddAmount",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-73",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            541.0,
            100.0,
            22.0
          ],
          "text": "loadmess 1",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-74",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            563.0,
            162.0,
            20.0
          ],
          "text": "Even  0–1",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-75",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            563.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-76",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            563.0,
            132.0,
            22.0
          ],
          "text": "prepend evenAmount",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-77",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            585.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-78",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            615.0,
            330.0,
            40.0
          ],
          "text": "0 Parallel · 1 Serial · 2 Triangle · 3 Sine",
          "linecount": 2
        }
      },
      {
        "box": {
          "id": "obj-79",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            651.0,
            330.0,
            20.0
          ],
          "text": "4 Crest · 5 Octave · 6 Dry feed"
        }
      },
      {
        "box": {
          "id": "obj-80",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            683.0,
            340.0,
            24.0
          ],
          "text": "TREATS / CHEBYSHEV",
          "fontsize": 15.0,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-81",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            714.0,
            162.0,
            20.0
          ],
          "text": "2nd harmonic",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-82",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            714.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-83",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            714.0,
            132.0,
            22.0
          ],
          "text": "prepend treat2",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-84",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            736.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-85",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            758.0,
            162.0,
            20.0
          ],
          "text": "3rd harmonic",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-86",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            758.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-87",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            758.0,
            132.0,
            22.0
          ],
          "text": "prepend treat3",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            780.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-89",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            802.0,
            162.0,
            20.0
          ],
          "text": "4th harmonic",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-90",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            802.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-91",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            802.0,
            132.0,
            22.0
          ],
          "text": "prepend treat4",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-92",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            824.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-93",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            440.0,
            846.0,
            162.0,
            20.0
          ],
          "text": "5th harmonic",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-94",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            601.0,
            846.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-95",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            674.0,
            846.0,
            132.0,
            22.0
          ],
          "text": "prepend treat5",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-96",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            601.0,
            868.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-97",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            90.0,
            340.0,
            24.0
          ],
          "text": "WAG / SNIFF / FM",
          "fontsize": 15.0,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-98",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            123.0,
            162.0,
            20.0
          ],
          "text": "Wag rate (Hz)",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-99",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            123.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0.05,
          "maximum": 15,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-100",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            123.0,
            132.0,
            22.0
          ],
          "text": "prepend wagRate",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-101",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            145.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0.8",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-102",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            167.0,
            162.0,
            20.0
          ],
          "text": "Sniff attack (ms)",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-103",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            167.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 1,
          "maximum": 1000,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-104",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            167.0,
            132.0,
            22.0
          ],
          "text": "prepend sniffAttack",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-105",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            189.0,
            100.0,
            22.0
          ],
          "text": "loadmess 10",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-106",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            211.0,
            162.0,
            20.0
          ],
          "text": "Sniff release (ms)",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-107",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            211.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 5,
          "maximum": 3000,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-108",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            211.0,
            132.0,
            22.0
          ],
          "text": "prepend sniffRelease",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-109",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            233.0,
            100.0,
            22.0
          ],
          "text": "loadmess 180",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-110",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            255.0,
            162.0,
            20.0
          ],
          "text": "Wag → Fold",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-111",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            255.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-112",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            255.0,
            132.0,
            22.0
          ],
          "text": "prepend wagFold",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-113",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            277.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-114",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            299.0,
            162.0,
            20.0
          ],
          "text": "Sniff → Fold",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-115",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            299.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-116",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            299.0,
            132.0,
            22.0
          ],
          "text": "prepend sniffFold",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-117",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            321.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-118",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            343.0,
            162.0,
            20.0
          ],
          "text": "Wag → Blend",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-119",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            343.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-120",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            343.0,
            132.0,
            22.0
          ],
          "text": "prepend wagBlend",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-121",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            365.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-122",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            387.0,
            162.0,
            20.0
          ],
          "text": "Sniff → Blend",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-123",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            387.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": -1,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-124",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            387.0,
            132.0,
            22.0
          ],
          "text": "prepend sniffBlend",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-125",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            409.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-126",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            431.0,
            162.0,
            20.0
          ],
          "text": "FM oscillator Hz",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-127",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            431.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0.05,
          "maximum": 2000,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-128",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            431.0,
            132.0,
            22.0
          ],
          "text": "prepend fmFrequency",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-129",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            453.0,
            100.0,
            22.0
          ],
          "text": "loadmess 110",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-130",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            475.0,
            162.0,
            20.0
          ],
          "text": "FM → Shape",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-131",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            475.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-132",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            475.0,
            132.0,
            22.0
          ],
          "text": "prepend fmShapeAmount",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-133",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            497.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-134",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            519.0,
            162.0,
            20.0
          ],
          "text": "FM → Fold",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-135",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            519.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-136",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            519.0,
            132.0,
            22.0
          ],
          "text": "prepend fmFoldAmount",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-137",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            541.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-138",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            563.0,
            162.0,
            20.0
          ],
          "text": "FM → Blend",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-139",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            563.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-140",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            563.0,
            132.0,
            22.0
          ],
          "text": "prepend fmBlendAmount",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-141",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            585.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-142",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            619.0,
            340.0,
            24.0
          ],
          "text": "CHEWER / DISTORTION",
          "fontsize": 15.0,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-143",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            651.0,
            162.0,
            20.0
          ],
          "text": "Bite / drive",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-144",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            651.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-145",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            651.0,
            132.0,
            22.0
          ],
          "text": "prepend biteAmount",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-146",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            673.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0.15",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-147",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            695.0,
            162.0,
            20.0
          ],
          "text": "Chew mix",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-148",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            695.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-149",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            695.0,
            132.0,
            22.0
          ],
          "text": "prepend chewMix",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-150",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            717.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-151",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            739.0,
            162.0,
            20.0
          ],
          "text": "Order: 0 pre / 1 post / 2 beside",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-152",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            739.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "minimum": 0,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-153",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            739.0,
            132.0,
            22.0
          ],
          "text": "prepend chewOrder",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-154",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            761.0,
            100.0,
            22.0
          ],
          "text": "loadmess 1",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-155",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            790.0,
            783.0,
            162.0,
            20.0
          ],
          "text": "Type: 0 soft / 1 hard / 2 fuzz",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-156",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            951.0,
            783.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "minimum": 0,
          "maximum": 2,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-157",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1024.0,
            783.0,
            132.0,
            22.0
          ],
          "text": "prepend chewType",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-158",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            951.0,
            805.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-159",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            1140.0,
            90.0,
            340.0,
            24.0
          ],
          "text": "GROOM / OUTPUT",
          "fontsize": 15.0,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-160",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            1140.0,
            123.0,
            162.0,
            20.0
          ],
          "text": "Mode: 0 off / 1 LP / 2 BP / 3 HP",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-161",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1301.0,
            123.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "int",
            "bang"
          ],
          "minimum": 0,
          "maximum": 3,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-162",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1374.0,
            123.0,
            132.0,
            22.0
          ],
          "text": "prepend groomMode",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-163",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1301.0,
            145.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-164",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            1140.0,
            167.0,
            162.0,
            20.0
          ],
          "text": "Cutoff (Hz)",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-165",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1301.0,
            167.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 20,
          "maximum": 18000,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-166",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1374.0,
            167.0,
            132.0,
            22.0
          ],
          "text": "prepend cutoffHz",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-167",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1301.0,
            189.0,
            100.0,
            22.0
          ],
          "text": "loadmess 8000",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-168",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            1140.0,
            211.0,
            162.0,
            20.0
          ],
          "text": "Whistle / resonance",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-169",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1301.0,
            211.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-170",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1374.0,
            211.0,
            132.0,
            22.0
          ],
          "text": "prepend whistle",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-171",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1301.0,
            233.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-172",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            1140.0,
            255.0,
            162.0,
            20.0
          ],
          "text": "Dry → Wet mix",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-173",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1301.0,
            255.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": 0,
          "maximum": 1,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-174",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1374.0,
            255.0,
            132.0,
            22.0
          ],
          "text": "prepend wetMix",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-175",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1301.0,
            277.0,
            100.0,
            22.0
          ],
          "text": "loadmess 0.7",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-176",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            1140.0,
            299.0,
            162.0,
            20.0
          ],
          "text": "Output gain (dB)",
          "fontsize": 11.5
        }
      },
      {
        "box": {
          "id": "obj-177",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            1301.0,
            299.0,
            67.0,
            22.0
          ],
          "outlettype": [
            "float",
            "bang"
          ],
          "minimum": -60,
          "maximum": 0,
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-178",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1374.0,
            299.0,
            132.0,
            22.0
          ],
          "text": "prepend outputDb",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-179",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1301.0,
            321.0,
            100.0,
            22.0
          ],
          "text": "loadmess -12",
          "outlettype": [
            ""
          ],
          "hidden": 1
        }
      },
      {
        "box": {
          "id": "obj-180",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            1140.0,
            355.0,
            326.0,
            50.0
          ],
          "text": "Leash is always on (soft knee at 0.8; full-scale ceiling). Output gain remains separate.",
          "linecount": 3
        }
      },
      {
        "box": {
          "id": "obj-181",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            1140.0,
            424.0,
            320.0,
            25.0
          ],
          "text": "STARTER PROJECT IDEAS",
          "fontsize": 15.0,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-182",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            1140.0,
            456.0,
            320.0,
            60.0
          ],
          "text": "1. Increase Fold slowly. Listen to the difference between Parallel and Serial. Blend at 0 or 1 to isolate.",
          "linecount": 3
        }
      },
      {
        "box": {
          "id": "obj-183",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            1140.0,
            522.0,
            320.0,
            56.0
          ],
          "text": "2. Turn Odd to 0 and Even to 1 while playing the sine demo. Compare the octave effect.",
          "linecount": 3
        }
      },
      {
        "box": {
          "id": "obj-184",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            1140.0,
            586.0,
            318.0,
            68.0
          ],
          "text": "3. Try a negative or positive Wag Fold depth, then Sniff Fold with live input. This reveals distinct control sources.",
          "linecount": 4
        }
      },
      {
        "box": {
          "id": "obj-185",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            1140.0,
            663.0,
            318.0,
            62.0
          ],
          "text": "4. With Toy A = Sine, turn up FM Shape gradually; FM Fold and Blend are independent destinations.",
          "linecount": 4
        }
      },
      {
        "box": {
          "id": "obj-186",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            1140.0,
            740.0,
            318.0,
            76.0
          ],
          "text": "Double-click each gen~ while unlocked to inspect its embedded code. Mute before switching sources or modes.",
          "linecount": 4
        }
      },
      {
        "box": {
          "id": "obj-187",
          "maxclass": "comment",
          "numinlets": 0,
          "numoutlets": 0,
          "patching_rect": [
            1140.0,
            826.0,
            318.0,
            64.0
          ],
          "text": "Not the full Buster plug-in. No oversampling, feedback/delay, auto level, pitch tracking, or host tempo sync.",
          "linecount": 4
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "obj-6",
            0
          ],
          "destination": [
            "obj-5",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-7",
            0
          ],
          "destination": [
            "obj-8",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-5",
            0
          ],
          "destination": [
            "obj-10",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-8",
            0
          ],
          "destination": [
            "obj-10",
            1
          ],
          "hidden": 0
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
            2
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-5",
            0
          ],
          "destination": [
            "obj-11",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-8",
            0
          ],
          "destination": [
            "obj-11",
            1
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-9",
            1
          ],
          "destination": [
            "obj-11",
            2
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-10",
            0
          ],
          "destination": [
            "obj-14",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-11",
            0
          ],
          "destination": [
            "obj-14",
            1
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-10",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-11",
            0
          ],
          "destination": [
            "obj-17",
            1
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-14",
            0
          ],
          "destination": [
            "obj-17",
            2
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-14",
            1
          ],
          "destination": [
            "obj-17",
            3
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-17",
            0
          ],
          "destination": [
            "obj-20",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-17",
            1
          ],
          "destination": [
            "obj-20",
            1
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-10",
            0
          ],
          "destination": [
            "obj-20",
            2
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-11",
            0
          ],
          "destination": [
            "obj-20",
            3
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-23",
            0
          ],
          "destination": [
            "obj-22",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-22",
            0
          ],
          "destination": [
            "obj-24",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-24",
            0
          ],
          "destination": [
            "obj-25",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-20",
            0
          ],
          "destination": [
            "obj-26",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-25",
            0
          ],
          "destination": [
            "obj-26",
            1
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-20",
            1
          ],
          "destination": [
            "obj-27",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-25",
            0
          ],
          "destination": [
            "obj-27",
            1
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-26",
            0
          ],
          "destination": [
            "obj-28",
            0
          ],
          "hidden": 0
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
            1
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-26",
            0
          ],
          "destination": [
            "obj-29",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-27",
            0
          ],
          "destination": [
            "obj-30",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-26",
            0
          ],
          "destination": [
            "obj-32",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-37",
            0
          ],
          "destination": [
            "obj-35",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-35",
            0
          ],
          "destination": [
            "obj-36",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-36",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-41",
            0
          ],
          "destination": [
            "obj-39",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-39",
            0
          ],
          "destination": [
            "obj-40",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-40",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-45",
            0
          ],
          "destination": [
            "obj-43",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-43",
            0
          ],
          "destination": [
            "obj-44",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-44",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-49",
            0
          ],
          "destination": [
            "obj-47",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-47",
            0
          ],
          "destination": [
            "obj-48",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-48",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-53",
            0
          ],
          "destination": [
            "obj-51",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
            0
          ],
          "destination": [
            "obj-52",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-52",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-57",
            0
          ],
          "destination": [
            "obj-55",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-55",
            0
          ],
          "destination": [
            "obj-56",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-56",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-61",
            0
          ],
          "destination": [
            "obj-59",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-59",
            0
          ],
          "destination": [
            "obj-60",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-60",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-65",
            0
          ],
          "destination": [
            "obj-63",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-63",
            0
          ],
          "destination": [
            "obj-64",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-64",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-69",
            0
          ],
          "destination": [
            "obj-67",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-67",
            0
          ],
          "destination": [
            "obj-68",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-68",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-73",
            0
          ],
          "destination": [
            "obj-71",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-71",
            0
          ],
          "destination": [
            "obj-72",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-72",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-77",
            0
          ],
          "destination": [
            "obj-75",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-75",
            0
          ],
          "destination": [
            "obj-76",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-76",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-84",
            0
          ],
          "destination": [
            "obj-82",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-82",
            0
          ],
          "destination": [
            "obj-83",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-83",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-88",
            0
          ],
          "destination": [
            "obj-86",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-86",
            0
          ],
          "destination": [
            "obj-87",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-87",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-92",
            0
          ],
          "destination": [
            "obj-90",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-90",
            0
          ],
          "destination": [
            "obj-91",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-91",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-96",
            0
          ],
          "destination": [
            "obj-94",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-94",
            0
          ],
          "destination": [
            "obj-95",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-95",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-101",
            0
          ],
          "destination": [
            "obj-99",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-99",
            0
          ],
          "destination": [
            "obj-100",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-100",
            0
          ],
          "destination": [
            "obj-14",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-105",
            0
          ],
          "destination": [
            "obj-103",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-103",
            0
          ],
          "destination": [
            "obj-104",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-104",
            0
          ],
          "destination": [
            "obj-14",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-109",
            0
          ],
          "destination": [
            "obj-107",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-107",
            0
          ],
          "destination": [
            "obj-108",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-108",
            0
          ],
          "destination": [
            "obj-14",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-113",
            0
          ],
          "destination": [
            "obj-111",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-111",
            0
          ],
          "destination": [
            "obj-112",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-112",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-117",
            0
          ],
          "destination": [
            "obj-115",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-115",
            0
          ],
          "destination": [
            "obj-116",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-116",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-121",
            0
          ],
          "destination": [
            "obj-119",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-119",
            0
          ],
          "destination": [
            "obj-120",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-120",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-125",
            0
          ],
          "destination": [
            "obj-123",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-123",
            0
          ],
          "destination": [
            "obj-124",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-124",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-129",
            0
          ],
          "destination": [
            "obj-127",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-127",
            0
          ],
          "destination": [
            "obj-128",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-128",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-133",
            0
          ],
          "destination": [
            "obj-131",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-131",
            0
          ],
          "destination": [
            "obj-132",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-132",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-137",
            0
          ],
          "destination": [
            "obj-135",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-135",
            0
          ],
          "destination": [
            "obj-136",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-136",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-141",
            0
          ],
          "destination": [
            "obj-139",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-139",
            0
          ],
          "destination": [
            "obj-140",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-140",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-146",
            0
          ],
          "destination": [
            "obj-144",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-144",
            0
          ],
          "destination": [
            "obj-145",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-145",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-150",
            0
          ],
          "destination": [
            "obj-148",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-148",
            0
          ],
          "destination": [
            "obj-149",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-149",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-154",
            0
          ],
          "destination": [
            "obj-152",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-152",
            0
          ],
          "destination": [
            "obj-153",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-153",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-158",
            0
          ],
          "destination": [
            "obj-156",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-156",
            0
          ],
          "destination": [
            "obj-157",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-157",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-163",
            0
          ],
          "destination": [
            "obj-161",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-161",
            0
          ],
          "destination": [
            "obj-162",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-162",
            0
          ],
          "destination": [
            "obj-20",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-167",
            0
          ],
          "destination": [
            "obj-165",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-165",
            0
          ],
          "destination": [
            "obj-166",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-166",
            0
          ],
          "destination": [
            "obj-20",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-171",
            0
          ],
          "destination": [
            "obj-169",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-169",
            0
          ],
          "destination": [
            "obj-170",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-170",
            0
          ],
          "destination": [
            "obj-20",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-175",
            0
          ],
          "destination": [
            "obj-173",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-173",
            0
          ],
          "destination": [
            "obj-174",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-174",
            0
          ],
          "destination": [
            "obj-20",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-179",
            0
          ],
          "destination": [
            "obj-177",
            0
          ],
          "hidden": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-177",
            0
          ],
          "destination": [
            "obj-178",
            0
          ],
          "hidden": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-178",
            0
          ],
          "destination": [
            "obj-20",
            0
          ],
          "hidden": 1
        }
      }
    ]
  }
}
