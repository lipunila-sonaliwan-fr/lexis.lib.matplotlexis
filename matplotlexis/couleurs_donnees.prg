&& CC BY-NC-SA 4.0 - jean-marc "jihem" quere 2026
&& MatplotLexis : données de couleurs (couleurs nommées CSS, palettes « tab », cartes de couleurs).
&& Cartes continues : 33 points échantillonnés (interpolation linéaire) ; qualitatives : liste exacte.

fonction MPL_COULEURS_NOMMEES()
  locale c = {}
  c["aliceblue"] = "#f0f8ff"
  c["antiquewhite"] = "#faebd7"
  c["aqua"] = "#00ffff"
  c["aquamarine"] = "#7fffd4"
  c["azure"] = "#f0ffff"
  c["beige"] = "#f5f5dc"
  c["bisque"] = "#ffe4c4"
  c["black"] = "#000000"
  c["blanchedalmond"] = "#ffebcd"
  c["blue"] = "#0000ff"
  c["blueviolet"] = "#8a2be2"
  c["brown"] = "#a52a2a"
  c["burlywood"] = "#deb887"
  c["cadetblue"] = "#5f9ea0"
  c["chartreuse"] = "#7fff00"
  c["chocolate"] = "#d2691e"
  c["coral"] = "#ff7f50"
  c["cornflowerblue"] = "#6495ed"
  c["cornsilk"] = "#fff8dc"
  c["crimson"] = "#dc143c"
  c["cyan"] = "#00ffff"
  c["darkblue"] = "#00008b"
  c["darkcyan"] = "#008b8b"
  c["darkgoldenrod"] = "#b8860b"
  c["darkgray"] = "#a9a9a9"
  c["darkgreen"] = "#006400"
  c["darkgrey"] = "#a9a9a9"
  c["darkkhaki"] = "#bdb76b"
  c["darkmagenta"] = "#8b008b"
  c["darkolivegreen"] = "#556b2f"
  c["darkorange"] = "#ff8c00"
  c["darkorchid"] = "#9932cc"
  c["darkred"] = "#8b0000"
  c["darksalmon"] = "#e9967a"
  c["darkseagreen"] = "#8fbc8f"
  c["darkslateblue"] = "#483d8b"
  c["darkslategray"] = "#2f4f4f"
  c["darkslategrey"] = "#2f4f4f"
  c["darkturquoise"] = "#00ced1"
  c["darkviolet"] = "#9400d3"
  c["deeppink"] = "#ff1493"
  c["deepskyblue"] = "#00bfff"
  c["dimgray"] = "#696969"
  c["dimgrey"] = "#696969"
  c["dodgerblue"] = "#1e90ff"
  c["firebrick"] = "#b22222"
  c["floralwhite"] = "#fffaf0"
  c["forestgreen"] = "#228b22"
  c["fuchsia"] = "#ff00ff"
  c["gainsboro"] = "#dcdcdc"
  c["ghostwhite"] = "#f8f8ff"
  c["gold"] = "#ffd700"
  c["goldenrod"] = "#daa520"
  c["gray"] = "#808080"
  c["green"] = "#008000"
  c["greenyellow"] = "#adff2f"
  c["grey"] = "#808080"
  c["honeydew"] = "#f0fff0"
  c["hotpink"] = "#ff69b4"
  c["indianred"] = "#cd5c5c"
  c["indigo"] = "#4b0082"
  c["ivory"] = "#fffff0"
  c["khaki"] = "#f0e68c"
  c["lavender"] = "#e6e6fa"
  c["lavenderblush"] = "#fff0f5"
  c["lawngreen"] = "#7cfc00"
  c["lemonchiffon"] = "#fffacd"
  c["lightblue"] = "#add8e6"
  c["lightcoral"] = "#f08080"
  c["lightcyan"] = "#e0ffff"
  c["lightgoldenrodyellow"] = "#fafad2"
  c["lightgray"] = "#d3d3d3"
  c["lightgreen"] = "#90ee90"
  c["lightgrey"] = "#d3d3d3"
  c["lightpink"] = "#ffb6c1"
  c["lightsalmon"] = "#ffa07a"
  c["lightseagreen"] = "#20b2aa"
  c["lightskyblue"] = "#87cefa"
  c["lightslategray"] = "#778899"
  c["lightslategrey"] = "#778899"
  c["lightsteelblue"] = "#b0c4de"
  c["lightyellow"] = "#ffffe0"
  c["lime"] = "#00ff00"
  c["limegreen"] = "#32cd32"
  c["linen"] = "#faf0e6"
  c["magenta"] = "#ff00ff"
  c["maroon"] = "#800000"
  c["mediumaquamarine"] = "#66cdaa"
  c["mediumblue"] = "#0000cd"
  c["mediumorchid"] = "#ba55d3"
  c["mediumpurple"] = "#9370db"
  c["mediumseagreen"] = "#3cb371"
  c["mediumslateblue"] = "#7b68ee"
  c["mediumspringgreen"] = "#00fa9a"
  c["mediumturquoise"] = "#48d1cc"
  c["mediumvioletred"] = "#c71585"
  c["midnightblue"] = "#191970"
  c["mintcream"] = "#f5fffa"
  c["mistyrose"] = "#ffe4e1"
  c["moccasin"] = "#ffe4b5"
  c["navajowhite"] = "#ffdead"
  c["navy"] = "#000080"
  c["oldlace"] = "#fdf5e6"
  c["olive"] = "#808000"
  c["olivedrab"] = "#6b8e23"
  c["orange"] = "#ffa500"
  c["orangered"] = "#ff4500"
  c["orchid"] = "#da70d6"
  c["palegoldenrod"] = "#eee8aa"
  c["palegreen"] = "#98fb98"
  c["paleturquoise"] = "#afeeee"
  c["palevioletred"] = "#db7093"
  c["papayawhip"] = "#ffefd5"
  c["peachpuff"] = "#ffdab9"
  c["peru"] = "#cd853f"
  c["pink"] = "#ffc0cb"
  c["plum"] = "#dda0dd"
  c["powderblue"] = "#b0e0e6"
  c["purple"] = "#800080"
  c["rebeccapurple"] = "#663399"
  c["red"] = "#ff0000"
  c["rosybrown"] = "#bc8f8f"
  c["royalblue"] = "#4169e1"
  c["saddlebrown"] = "#8b4513"
  c["salmon"] = "#fa8072"
  c["sandybrown"] = "#f4a460"
  c["seagreen"] = "#2e8b57"
  c["seashell"] = "#fff5ee"
  c["sienna"] = "#a0522d"
  c["silver"] = "#c0c0c0"
  c["skyblue"] = "#87ceeb"
  c["slateblue"] = "#6a5acd"
  c["slategray"] = "#708090"
  c["slategrey"] = "#708090"
  c["snow"] = "#fffafa"
  c["springgreen"] = "#00ff7f"
  c["steelblue"] = "#4682b4"
  c["tan"] = "#d2b48c"
  c["teal"] = "#008080"
  c["thistle"] = "#d8bfd8"
  c["tomato"] = "#ff6347"
  c["turquoise"] = "#40e0d0"
  c["violet"] = "#ee82ee"
  c["wheat"] = "#f5deb3"
  c["white"] = "#ffffff"
  c["whitesmoke"] = "#f5f5f5"
  c["yellow"] = "#ffff00"
  c["yellowgreen"] = "#9acd32"
  c["tab:blue"] = "#1f77b4"
  c["tab:orange"] = "#ff7f0e"
  c["tab:green"] = "#2ca02c"
  c["tab:red"] = "#d62728"
  c["tab:purple"] = "#9467bd"
  c["tab:brown"] = "#8c564b"
  c["tab:pink"] = "#e377c2"
  c["tab:gray"] = "#7f7f7f"
  c["tab:olive"] = "#bcbd22"
  c["tab:cyan"] = "#17becf"
  c["b"] = "#0000ff"
  c["g"] = "#008000"
  c["r"] = "#ff0000"
  c["c"] = "#00bfbf"
  c["m"] = "#bf00bf"
  c["y"] = "#bfbf00"
  c["k"] = "#000000"
  c["w"] = "#ffffff"
retourner c

fonction MPL_CARTES_DONNEES()
  locale c = {}
  c["viridis"] = {genre = "continue", c = "#440154 #470d60 #48186a #482374 #472d7b #453781 #424086 #3e4989 #3b528b #375b8d #33638d #2f6b8e #2c728e #297a8e #26828e #23898e #21918c #1f988b #1fa088 #22a785 #28ae80 #32b67a #3fbc73 #4ec36b #5ec962 #70cf57 #84d44b #98d83e #addc30 #c2df23 #d8e219 #ece51b #fde725"}
  c["plasma"] = {genre = "continue", c = "#0d0887 #220690 #310597 #3f049c #4c02a1 #5901a5 #6600a7 #7201a8 #7e03a8 #8a09a5 #9511a1 #a01a9c #aa2395 #b32c8e #bc3587 #c43e7f #cc4778 #d35171 #da5a6a #e06363 #e66c5c #eb7655 #f0804e #f58b47 #f89540 #fba139 #fdac33 #feb82c #fdc527 #fcd225 #f8df25 #f4ed27 #f0f921"}
  c["inferno"] = {genre = "continue", c = "#000004 #040312 #0b0724 #150b37 #210c4a #2f0a5b #3d0965 #4a0c6b #57106e #64156e #71196e #7d1e6d #8a226a #972766 #a32c61 #b0315b #bc3754 #c73e4c #d24644 #db503b #e45a31 #eb6628 #f1731d #f68013 #f98e09 #fb9d07 #fcac11 #fbbc21 #f9cb35 #f5db4c #f2ea69 #f3f68a #fcffa4"}
  c["magma"] = {genre = "continue", c = "#000004 #030312 #0a0822 #130d34 #1d1147 #29115a #36106b #440f76 #51127c #5d177f #6a1c81 #762181 #832681 #902a81 #9c2e7f #aa337d #b73779 #c43c75 #d0416f #dc4869 #e75263 #ef5d5e #f56b5c #f9795d #fc8961 #fd9869 #fea772 #feb67c #fec488 #fed395 #fde2a3 #fcf0b2 #fcfdbf"}
  c["cividis"] = {genre = "continue", c = "#00224e #00285b #002e6a #053371 #1a386f #273e6e #32436d #3b496c #434e6c #4b546c #535a6d #5a5f6e #61656f #686a71 #6f7073 #767676 #7d7c78 #848279 #8c8878 #938e78 #9b9476 #a39a74 #aba072 #b4a76f #bcae6c #c4b468 #cdbb63 #d5c25e #dec958 #e7d150 #f0d846 #f9e03a #fee838"}
  c["greys"] = {genre = "continue", c = "#ffffff #fbfbfb #f7f7f7 #f4f4f4 #f0f0f0 #eaeaea #e4e4e4 #dfdfdf #d9d9d9 #d2d2d2 #cbcbcb #c4c4c4 #bdbdbd #b3b3b3 #a9a9a9 #9f9f9f #959595 #8d8d8d #848484 #7b7b7b #727272 #6a6a6a #626262 #5a5a5a #515151 #464646 #3a3a3a #2f2f2f #242424 #1b1b1b #111111 #080808 #000000"}
  c["purples"] = {genre = "continue", c = "#fcfbfd #f9f7fb #f5f4f9 #f2f0f7 #efedf5 #eae8f2 #e4e3f0 #dfdfed #dadaeb #d2d2e7 #cbcbe3 #c3c4e0 #bcbddc #b4b4d7 #adabd2 #a5a2cd #9e9ac8 #9692c4 #8e8bc1 #8784bd #807cba #7a71b4 #7566ae #6f5ba8 #6950a3 #64459e #5e3b98 #593093 #53268f #4e1c8a #491285 #440981 #3f007d"}
  c["blues"] = {genre = "continue", c = "#f7fbff #f1f7fd #eaf3fb #e4eff9 #deebf7 #d8e7f5 #d2e3f3 #ccdff1 #c6dbef #bcd7eb #b2d2e8 #a8cee4 #9dcae1 #91c3de #84bcdb #77b5d9 #6aaed6 #60a7d2 #56a0ce #4b98ca #4191c6 #3989c1 #3181bd #2979b9 #2070b4 #1a68ae #1460a8 #0e58a2 #08509b #08488e #084082 #083776 #08306b"}
  c["greens"] = {genre = "continue", c = "#f7fcf5 #f2faf0 #eef8ea #e9f7e5 #e5f5e0 #ddf2d8 #d6efd0 #ceecc8 #c7e9c0 #bde5b6 #b4e1ad #aadda4 #a0d99b #95d391 #8ace88 #7fc97f #73c476 #66bd6f #5ab769 #4db163 #40aa5d #39a257 #319a50 #2a924a #228a44 #19833e #117b38 #087432 #006c2c #006227 #005723 #004d1f #00441b"}
  c["oranges"] = {genre = "continue", c = "#fff5eb #fff1e4 #feeddc #feead5 #fee6ce #fee0c3 #fddbb8 #fdd5ad #fdd0a2 #fdc794 #fdbf86 #fdb678 #fdae6a #fda55f #fd9d53 #fd9547 #fd8c3b #fa8331 #f77a27 #f4711c #f16813 #eb600e #e4580a #de5005 #d84801 #cb4302 #be3f02 #b13a03 #a53603 #9b3203 #912e04 #882a04 #7f2704"}
  c["reds"] = {genre = "continue", c = "#fff5f0 #fff0e8 #feeae1 #fee5d9 #fee0d2 #fdd7c6 #fdcdb9 #fcc4ad #fcbba1 #fcb095 #fca689 #fc9c7d #fc9272 #fc8767 #fb7d5d #fb7353 #fb694a #f85d42 #f5523a #f24633 #ee3a2c #e53228 #dc2924 #d32020 #ca181d #c1161b #b71319 #ad1117 #a30f15 #940b13 #840711 #75030f #67000d"}
  c["ylorbr"] = {genre = "continue", c = "#ffffe5 #fffddb #fffbd0 #fff9c6 #fff7bc #fff2b1 #feeda6 #fee89b #fee390 #fedb80 #fed36f #fecb5f #fec34f #feb945 #feae3b #fea332 #fe9829 #f98e23 #f5841e #f07919 #eb6f14 #e3660f #db5d0b #d35406 #cb4b02 #be4503 #b13f03 #a43904 #983404 #8b3005 #7e2c05 #712806 #662506"}
  c["ylorrd"] = {genre = "continue", c = "#ffffcc #fffac1 #fff6b6 #fff1ab #ffeda0 #ffe895 #fee38b #fede80 #fed976 #fecf6b #fec561 #febb56 #feb24c #fea848 #fd9f44 #fd9640 #fd8c3c #fd7c37 #fc6c33 #fc5d2e #fc4d2a #f54026 #ef3323 #e9261f #e2191c #d9131f #cf0c21 #c50624 #bb0026 #ac0026 #9d0026 #8d0026 #800026"}
  c["orrd"] = {genre = "continue", c = "#fff7ec #fff3e3 #feefda #feecd1 #fee8c8 #fee3bd #fddeb3 #fdd9a8 #fdd49e #fdce97 #fdc791 #fdc18a #fdba83 #fdaf79 #fca36e #fc9863 #fc8c59 #f98254 #f57850 #f26e4c #ef6447 #e9573d #e24933 #dc3c28 #d62f1e #cd2316 #c4170f #bb0b07 #b20000 #a50000 #970000 #8a0000 #7f0000"}
  c["purd"] = {genre = "continue", c = "#f7f4f9 #f3eff6 #efeaf4 #ebe6f1 #e7e1ef #e2d7ea #ddcde4 #d9c3df #d4b9da #d1afd5 #cea6d0 #cc9dcc #c993c7 #cf88c1 #d47cbb #da70b5 #df64af #e155a6 #e3469c #e53793 #e72989 #e0237c #da1d6f #d41762 #cd1256 #bf0d51 #b2094c #a40447 #970042 #8a0039 #7e0030 #720027 #67001f"}
  c["rdpu"] = {genre = "continue", c = "#fff7f3 #fef1ed #feebe8 #fde6e2 #fde0dd #fdd9d6 #fcd2ce #fcccc7 #fcc5c0 #fbbbbd #fbb2ba #faa8b8 #fa9eb5 #f991b0 #f883ab #f875a6 #f767a1 #f05a9e #ea4d9c #e34099 #dc3397 #d02690 #c4198a #b90d84 #ad017e #a0017c #93017a #860179 #790177 #6c0173 #600070 #54006d #49006a"}
  c["bupu"] = {genre = "continue", c = "#f7fcfd #f1f8fb #ebf4f8 #e6f0f6 #e0ecf4 #d8e6f0 #cfdfed #c7d9e9 #bfd3e6 #b6cde3 #aec7e0 #a6c2dd #9ebcda #99b2d5 #95a8d0 #909fcb #8c95c6 #8c8bc0 #8c80bb #8c75b6 #8c6ab1 #8b60ac #8a55a7 #894ba2 #88409c #863394 #84278c #831a83 #800f7b #730b6e #650762 #580356 #4d004b"}
  c["gnbu"] = {genre = "continue", c = "#f7fcf0 #f1faeb #ebf7e5 #e6f5e0 #e0f3db #dbf1d5 #d6efd0 #d1edca #ccebc5 #c3e7c1 #bae4bd #b1e0b9 #a7ddb5 #9cd9b9 #91d4bd #86d0c0 #7accc4 #6fc5c8 #64bfcc #58b9d0 #4db2d3 #45a8cd #3c9fc8 #3395c3 #2a8bbe #2182b9 #1979b5 #1070b0 #0867ab #085da0 #085395 #08498a #084081"}
  c["pubu"] = {genre = "continue", c = "#fff7fb #faf3f9 #f5eff6 #f1ebf4 #ece7f2 #e5e1ef #dedcec #d7d6e9 #d0d1e6 #c5cce3 #bbc7e0 #b0c2de #a5bddb #99b8d8 #8cb3d5 #80aed2 #73a9cf #63a2cb #549cc7 #4496c3 #358fc0 #2987bc #1c7fb8 #1077b4 #056faf #056aa6 #04649e #045f95 #04598c #03517e #034871 #023f64 #023858"}
  c["ylgnbu"] = {genre = "continue", c = "#ffffd9 #fafdcf #f6fbc5 #f1fabb #edf8b1 #e3f4b2 #daf0b3 #d0edb3 #c6e9b4 #b4e2b6 #a2dbb8 #90d4b9 #7ecdbb #6fc7bd #5fc1c0 #50bbc2 #40b5c4 #37acc3 #2ea3c2 #259ac1 #1d90c0 #1e83ba #2076b3 #216aad #225da8 #2352a3 #24489d #243d98 #243392 #1d2e83 #162874 #0e2265 #081d58"}
  c["pubugn"] = {genre = "continue", c = "#fff7fb #faf2f8 #f5ecf5 #f1e7f3 #ece2f0 #e5deed #ded9eb #d7d5e8 #d0d1e6 #c5cce3 #bbc7e0 #b0c2de #a5bddb #95b8d8 #86b3d5 #76aed2 #66a9cf #5aa2cb #4e9cc7 #4196c3 #3590bf #288cb1 #1b88a4 #0e8496 #028189 #027b7d #017670 #017164 #016b58 #01614f #015846 #014e3e #014636"}
  c["bugn"] = {genre = "continue", c = "#f7fcfd #f2fafc #eef8fb #e9f7fa #e5f5f9 #dff3f4 #d8f0ef #d2eeeb #ccece6 #bfe7de #b2e2d7 #a5ddd0 #98d8c9 #8cd2bf #7fcdb6 #72c7ad #65c2a3 #5cbd98 #53b88c #4ab381 #40ad75 #39a569 #319c5c #2a9350 #228a44 #19833e #117b38 #087432 #006c2c #006227 #005723 #004d1f #00441b"}
  c["ylgn"] = {genre = "continue", c = "#ffffe5 #fdfeda #fbfdcf #f9fdc4 #f7fcb9 #eff9b3 #e8f6ae #e0f3a8 #d9f0a3 #ceeb9e #c3e698 #b8e293 #acdd8e #9fd788 #92d183 #84cb7e #77c679 #69bf72 #5cb86b #4eb163 #40aa5c #39a056 #31974f #2a8d49 #228343 #197c40 #11753d #086e3a #006737 #005e33 #005530 #004d2c #004529"}
  c["binary"] = {genre = "continue", c = "#ffffff #f7f7f7 #efefef #e7e7e7 #dfdfdf #d7d7d7 #cfcfcf #c7c7c7 #bfbfbf #b7b7b7 #afafaf #a7a7a7 #9f9f9f #979797 #8f8f8f #878787 #7f7f7f #777777 #6f6f6f #676767 #5f5f5f #575757 #4f4f4f #474747 #3f3f3f #373737 #2f2f2f #272727 #1f1f1f #171717 #0f0f0f #070707 #000000"}
  c["gist_yarg"] = {genre = "continue", c = "#ffffff #f7f7f7 #efefef #e7e7e7 #dfdfdf #d7d7d7 #cfcfcf #c7c7c7 #bfbfbf #b7b7b7 #afafaf #a7a7a7 #9f9f9f #979797 #8f8f8f #878787 #7f7f7f #777777 #6f6f6f #676767 #5f5f5f #575757 #4f4f4f #474747 #3f3f3f #373737 #2f2f2f #272727 #1f1f1f #171717 #0f0f0f #070707 #000000"}
  c["gray"] = {genre = "continue", c = "#000000 #080808 #101010 #181818 #202020 #282828 #303030 #383838 #404040 #484848 #505050 #585858 #606060 #686868 #707070 #787878 #808080 #888888 #909090 #989898 #a0a0a0 #a8a8a8 #b0b0b0 #b8b8b8 #c0c0c0 #c8c8c8 #d0d0d0 #d8d8d8 #e0e0e0 #e8e8e8 #f0f0f0 #f8f8f8 #ffffff"}
  c["bone"] = {genre = "continue", c = "#000000 #07070a #0e0e13 #15151d #1c1c27 #232331 #2a2a3a #313144 #38384e #3f3f58 #464661 #4d4d6b #545574 #5b5f7b #626882 #697289 #707b90 #778597 #7e8f9e #8598a5 #8ca2ac #93acb3 #9ab5ba #a1bfc1 #a9c8c8 #b4cfcf #bfd6d6 #cadddd #d5e4e4 #e0ebeb #eaf2f2 #f5f9f9 #ffffff"}
  c["pink"] = {genre = "continue", c = "#1e0000 #402525 #553434 #664040 #744a4a #815252 #8d5a5a #976262 #a16868 #ab6f6f #b47575 #bc7a7a #c38280 #c68e85 #ca988a #cda28f #d0ac94 #d4b598 #d7bd9c #dac5a1 #ddcda5 #e0d5a9 #e3dcad #e6e3b1 #e9e9b6 #ececc1 #efefcb #f2f2d5 #f4f4de #f7f7e7 #fafaf0 #fdfdf8 #ffffff"}
  c["spring"] = {genre = "continue", c = "#ff00ff #ff08f7 #ff10ef #ff18e7 #ff20df #ff28d7 #ff30cf #ff38c7 #ff40bf #ff48b7 #ff50af #ff58a7 #ff609f #ff6897 #ff708f #ff7887 #ff807f #ff8877 #ff906f #ff9867 #ffa05f #ffa857 #ffb04f #ffb847 #ffc03f #ffc837 #ffd02f #ffd827 #ffe01f #ffe817 #fff00f #fff807 #ffff00"}
  c["summer"] = {genre = "continue", c = "#008066 #088466 #108866 #188c66 #209066 #289366 #309866 #389c66 #40a066 #48a366 #50a866 #58ac66 #60b066 #68b366 #70b866 #78bc66 #80c066 #88c366 #90c866 #98cc66 #a0d066 #a8d366 #b0d866 #b8dc66 #c0e066 #c8e366 #d0e866 #d8ec66 #e0f066 #e8f366 #f0f866 #f8fc66 #ffff66"}
  c["autumn"] = {genre = "continue", c = "#ff0000 #ff0800 #ff1000 #ff1800 #ff2000 #ff2800 #ff3000 #ff3800 #ff4000 #ff4800 #ff5000 #ff5800 #ff6000 #ff6800 #ff7000 #ff7800 #ff8000 #ff8800 #ff9000 #ff9800 #ffa000 #ffa800 #ffb000 #ffb800 #ffc000 #ffc800 #ffd000 #ffd800 #ffe000 #ffe800 #fff000 #fff800 #ffff00"}
  c["winter"] = {genre = "continue", c = "#0000ff #0008fb #0010f7 #0018f3 #0020ef #0028eb #0030e7 #0038e3 #0040df #0048db #0050d7 #0058d3 #0060cf #0068cb #0070c7 #0078c3 #0080bf #0088bb #0090b7 #0098b3 #00a0af #00a8ab #00b0a7 #00b8a3 #00c09f #00c89b #00d097 #00d893 #00e08f #00e88b #00f087 #00f883 #00ff80"}
  c["cool"] = {genre = "continue", c = "#00ffff #08f7ff #10efff #18e7ff #20dfff #28d7ff #30cfff #38c7ff #40bfff #48b7ff #50afff #58a7ff #609fff #6897ff #708fff #7887ff #807fff #8877ff #906fff #9867ff #a05fff #a857ff #b04fff #b847ff #c03fff #c837ff #d02fff #d827ff #e01fff #e817ff #f00fff #f807ff #ff00ff"}
  c["wistia"] = {genre = "continue", c = "#e4ff7a #e7fc6e #ebf962 #eef656 #f2f34a #f5f13e #f8ee32 #fceb26 #ffe81a #ffe217 #ffdd13 #ffd810 #ffd20d #ffcd0a #ffc706 #ffc203 #ffbd00 #ffb900 #ffb500 #ffb200 #ffae00 #ffab00 #ffa700 #ffa300 #ffa000 #ff9b00 #fe9700 #fe9300 #fd8f00 #fd8b00 #fd8700 #fc8300 #fc7f00"}
  c["hot"] = {genre = "continue", c = "#0b0000 #200000 #350000 #4a0000 #5f0000 #740000 #890000 #9e0000 #b30000 #c80000 #dd0000 #f20000 #ff0800 #ff1d00 #ff3200 #ff4700 #ff5c00 #ff7100 #ff8600 #ff9b00 #ffb000 #ffc500 #ffda00 #ffef00 #ffff07 #ffff26 #ffff46 #ffff65 #ffff85 #ffffa4 #ffffc4 #ffffe3 #ffffff"}
  c["afmhot"] = {genre = "continue", c = "#000000 #100000 #200000 #300000 #400000 #500000 #600000 #700000 #800000 #901000 #a02000 #b03000 #c04000 #d05000 #e06000 #f07000 #ff8001 #ff9011 #ffa021 #ffb031 #ffc041 #ffd051 #ffe061 #fff071 #ffff81 #ffff91 #ffffa1 #ffffb1 #ffffc1 #ffffd1 #ffffe1 #fffff1 #ffffff"}
  c["gist_heat"] = {genre = "continue", c = "#000000 #0c0000 #180000 #240000 #300000 #3c0000 #480000 #540000 #600000 #6c0000 #780000 #840000 #900000 #9c0000 #a80000 #b40000 #c00100 #cc1100 #d82100 #e43100 #f04100 #fc5100 #ff6100 #ff7100 #ff8103 #ff9123 #ffa143 #ffb163 #ffc183 #ffd1a3 #ffe1c3 #fff1e3 #ffffff"}
  c["copper"] = {genre = "continue", c = "#000000 #0a0604 #140c08 #1e130c #281910 #311f14 #3b2518 #452c1c #4f3220 #593824 #633e28 #6d452c #774b30 #805134 #8a5738 #945e3c #9e6440 #a86a44 #b27048 #bc774c #c67d50 #d08354 #d98958 #e3905c #ed9660 #f79c64 #ffa267 #ffa96b #ffaf6f #ffb573 #ffbb77 #ffc27b #ffc77f"}
  c["piyg"] = {genre = "continue", c = "#8e0152 #9f095f #b1116d #c2197a #cb3289 #d34f99 #db6ca8 #e283b7 #e897c4 #eeabd2 #f3bcdd #f6c9e3 #fad6ea #fde2f0 #fbe9f2 #f9f0f5 #f7f7f6 #f1f6ea #ecf6de #e7f5d2 #d9f0bc #cbe9a4 #bde38d #acd977 #9acd61 #88c24c #77b53c #67a832 #589b28 #498d20 #3d7f1e #31711b #276419"}
  c["prgn"] = {genre = "continue", c = "#40004b #510d5d #621a6e #732880 #7f3c8d #8a529a #9568a6 #a17ab2 #ae8bbd #bb9cc9 #c7abd2 #d3bada #dec9e2 #e8d7e9 #ede2ee #f2edf3 #f6f7f6 #edf5eb #e4f2e0 #daf0d4 #cbeac5 #bbe4b5 #abdda5 #96d192 #7ec37f #66b56b #50a65a #3c954d #298440 #187334 #10632b #075223 #00441b"}
  c["brbg"] = {genre = "continue", c = "#543005 #663a07 #774508 #894f0a #995d13 #a96c1e #b97b29 #c58e3d #cfa256 #d9b76f #e2c787 #e9d39d #f1dfb3 #f6e9c7 #f6edd7 #f5f1e6 #f4f5f5 #e6f1f0 #d7eeeb #c9eae6 #b4e2db #9dd9d0 #87d0c5 #70c1b6 #58b0a7 #419f97 #2d8f87 #1d8078 #0c7169 #016259 #01554b #00483d #003c30"}
  c["puor"] = {genre = "continue", c = "#7f3b08 #8f4407 #a04d07 #b05606 #be630a #cd700e #db7d12 #e68d23 #ef9e3c #f8ae55 #fdbd6e #fdca88 #fed7a2 #fde2bb #fbe9cf #f9f0e4 #f6f6f7 #ededf3 #e3e4ef #d9dbeb #cecde4 #c2bedc #b6b0d4 #a79fca #988dbe #887cb2 #7967a6 #6b4f9b #5d3790 #502382 #44176f #380b5c #2d004b"}
  c["rdgy"] = {genre = "continue", c = "#67001f #7f0823 #960f27 #ae172a #bb2a34 #c6413e #d25849 #dc6e57 #e58368 #ef9979 #f5ac8b #f8bda1 #fbceb7 #fddecb #fee9dd #fef4ef #fefefe #f5f5f5 #ebebeb #e1e1e1 #d6d6d6 #cacaca #bebebe #afafaf #9f9f9f #8f8f8f #7e7e7e #6c6c6c #5a5a5a #484848 #383838 #282828 #1a1a1a"}
  c["rdbu"] = {genre = "continue", c = "#67001f #7f0823 #960f27 #ae172a #bb2a34 #c6413e #d25849 #dc6e57 #e58368 #ef9979 #f5ac8b #f8bda1 #fbceb7 #fdddcb #fbe6da #f9efe9 #f6f7f7 #eaf1f5 #deebf2 #d2e6f0 #c0dceb #acd2e5 #98c8e0 #81bad8 #68abd0 #4f9bc7 #3e8cbf #337eb8 #2870b1 #1e61a5 #15508d #0d3f76 #053061"}
  c["rdylbu"] = {genre = "continue", c = "#a50026 #b50f26 #c41e27 #d42d27 #de402e #e75337 #f16640 #f67a49 #f98e52 #fba35c #fdb567 #fdc576 #fed485 #fee294 #feeca2 #fff6b1 #feffc0 #f5fbd2 #ebf7e4 #e1f3f6 #d1ecf4 #c1e4ef #b0dcea #9fd0e4 #8ec2dc #7db4d5 #6da4cc #5e93c3 #4f81ba #436fb1 #3d5ba7 #36479e #313695"}
  c["rdylgn"] = {genre = "continue", c = "#a50026 #b50f26 #c41e27 #d42d27 #de402e #e75337 #f16640 #f67a49 #f98e52 #fba35c #fdb567 #fdc574 #fed481 #fee28f #feec9f #fff6b0 #feffbe #f2faae #e6f59d #daf08d #cbe982 #bbe278 #abdb6d #98d368 #84ca66 #70c164 #5ab760 #42ac5a #2aa054 #17934e #0f8446 #07753e #006837"}
  c["spectral"] = {genre = "continue", c = "#9e0142 #af1446 #c1274a #d23a4e #dd4a4c #e75948 #f06744 #f67a49 #f98e52 #fba35c #fdb567 #fdc574 #fed481 #fee28f #feec9f #fff6b0 #ffffbe #f7fcb2 #eff9a6 #e7f59a #d6ee9b #c3e79f #b1dfa3 #9cd7a4 #86cfa5 #71c6a5 #5eb9a9 #4ea7b0 #3d95b8 #3682ba #4471b2 #525fa9 #5e4fa2"}
  c["coolwarm"] = {genre = "continue", c = "#3b4cc0 #445acc #4e68d8 #5875e1 #6282ea #6c8ff1 #779af7 #82a6fb #8db0fe #98b9ff #a3c2fe #aec9fc #b9d0f9 #c3d5f4 #ccd9ed #d5dbe5 #dddcdc #e5d8d1 #ecd3c5 #f1ccb8 #f5c4ac #f7ba9f #f7b093 #f6a586 #f4987a #f08b6e #eb7d62 #e46e56 #dd5f4b #d44e41 #ca3b37 #be242e #b40426"}
  c["bwr"] = {genre = "continue", c = "#0000ff #1010ff #2020ff #3030ff #4040ff #5050ff #6060ff #7070ff #8080ff #9090ff #a0a0ff #b0b0ff #c0c0ff #d0d0ff #e0e0ff #f0f0ff #fffefe #ffeeee #ffdede #ffcece #ffbebe #ffaeae #ff9e9e #ff8e8e #ff7e7e #ff6e6e #ff5e5e #ff4e4e #ff3e3e #ff2e2e #ff1e1e #ff0e0e #ff0000"}
  c["seismic"] = {genre = "continue", c = "#00004c #000063 #000079 #000090 #0000a6 #0000bc #0000d3 #0000e9 #0101ff #2121ff #4141ff #6161ff #8181ff #a1a1ff #c1c1ff #e1e1ff #fffdfd #ffdddd #ffbdbd #ff9d9d #ff7d7d #ff5d5d #ff3d3d #ff1d1d #fe0000 #ee0000 #de0000 #ce0000 #be0000 #ae0000 #9e0000 #8e0000 #800000"}
  c["twilight"] = {genre = "continue", c = "#e2d9e2 #d7d7dd #c4ced4 #acc2cc #95b5c7 #81a6c3 #7297c1 #6887be #6276ba #5f64b5 #5e51ad #5d3da1 #592a8f #511b77 #45135c #381145 #2f1436 #3a113a #4a1342 #5f174a #741e4f #872750 #983550 #a64550 #b25652 #bb6958 #c27c63 #c89073 #cca389 #d1b6a3 #d8c7be #dfd4d6 #e2d9e2"}
  c["twilight_shifted"] = {genre = "continue", c = "#301437 #381145 #45135c #511b77 #592a8f #5d3da1 #5e51ad #5f64b5 #6276ba #6887be #7297c1 #81a6c3 #95b5c7 #acc2cc #c4ced4 #d7d7dd #e2d9e2 #dfd4d6 #d8c7be #d1b6a3 #cca389 #c89073 #c27c63 #bb6958 #b25652 #a64550 #983550 #872750 #741e4f #5f174a #4a1342 #3a113a #2f1436"}
  c["hsv"] = {genre = "continue", c = "#ff0000 #ff2f00 #ff5f00 #ff8e00 #ffbd00 #ffec00 #e2ff00 #b3ff00 #84ff00 #55ff00 #25ff00 #02ff0c #00ff39 #00ff68 #00ff97 #00ffc7 #00fff6 #00d9ff #00aaff #007aff #004bff #001cff #1300ff #4300ff #7200ff #a100ff #d000ff #fa00f9 #ff00cf #ff00a0 #ff0071 #ff0041 #ff0018"}
  c["ocean"] = {genre = "continue", c = "#008000 #007408 #006810 #005c18 #005020 #004428 #003830 #002c38 #002040 #001448 #000850 #000458 #001060 #001d68 #002870 #003478 #004080 #004d88 #005890 #006498 #0070a0 #007da8 #1288b0 #2a94b8 #42a0c0 #5aacc8 #72b9d0 #8ac4d8 #a2d0e0 #badce8 #d2e8f0 #eaf4f8 #ffffff"}
  c["gist_earth"] = {genre = "continue", c = "#000000 #050274 #0b1575 #102777 #153978 #1b497a #20597b #25677d #2b737e #308080 #348576 #38896c #3b8e62 #3f9258 #43974f #4c9c47 #5ea04b #6fa450 #7fa853 #8cab56 #99af58 #a7b25b #b4b65d #b9b260 #bdab62 #c0a465 #c8a779 #d1ae8c #dab7a0 #e3c3b6 #ecd3ce #f5e7e6 #fdfbfb"}
  c["terrain"] = {genre = "continue", c = "#333399 #2848ae #1e5ec4 #1373d9 #0888ee #009cf4 #00acc4 #00bc94 #01cc66 #21d36d #41d973 #61df79 #81e680 #a1ec86 #c1f38d #e1f993 #fefe98 #eee990 #ded587 #cec07f #beac76 #ae976d #9e8365 #8e6e5c #815e56 #91726c #a18781 #b19b96 #c1b0ac #d1c4c1 #e1d9d7 #f1edec #ffffff"}
  c["gnuplot"] = {genre = "continue", c = "#000000 #2d0032 #400062 #4e008e #5a01b5 #6501d5 #6f02ec #7703fa #8004ff #8706fa #8f08eb #960ad3 #9c0eb3 #a3118c #a9165f #af1b2f #b52000 #ba2700 #c02e00 #c53600 #ca3f00 #cf4900 #d45400 #d96000 #dd6d00 #e27b00 #e68a00 #eb9b00 #efad00 #f3c000 #f7d500 #fbeb00 #ffff00"}
  c["gnuplot2"] = {genre = "continue", c = "#000000 #000020 #000040 #000060 #000080 #0000a0 #0000c0 #0000e0 #0100ff #1a00ff #3300ff #4c00ff #6500ff #7e00ff #970af5 #b01ae5 #c92ad5 #e23ac5 #fb4ab5 #ff5aa5 #ff6a95 #ff7a85 #ff8a75 #ff9a65 #ffaa55 #ffba45 #ffca35 #ffda25 #ffea15 #fffa05 #ffff43 #ffffa7 #ffffff"}
  c["cmrmap"] = {genre = "continue", c = "#000000 #0a0a20 #131340 #1d1d60 #262680 #302690 #3a26a0 #4326b0 #4d26bf #602aaf #732d9f #87308f #9a337e #b43668 #cd3a52 #e73d3b #ff4126 #f8511c #f26112 #eb7109 #e68100 #e69107 #e6a10d #e6b114 #e6c01c #e6ca36 #e6d34f #e6dd69 #e6e683 #ededa3 #f3f3c3 #f9f9e3 #ffffff"}
  c["cubehelix"] = {genre = "continue", c = "#000000 #0c050e #150b1d #19132d #1b1e3b #192a46 #17374d #15464e #16534c #1a6046 #236a3e #317236 #447731 #5a7a2f #727b32 #8a7a3b #a1794a #b5795e #c57a76 #cf7e8f #d484a9 #d48dc1 #d198d4 #cca6e4 #c6b4ee #c2c3f2 #c1d1f3 #c4ddf2 #cbe8f0 #d6f0ef #e3f6f0 #f2fbf6 #ffffff"}
  c["brg"] = {genre = "continue", c = "#0000ff #1000ef #2000df #3000cf #4000bf #5000af #60009f #70008f #80007f #90006f #a0005f #b0004f #c0003f #d0002f #e0001f #f0000f #fe0100 #ee1100 #de2100 #ce3100 #be4100 #ae5100 #9e6100 #8e7100 #7e8100 #6e9100 #5ea100 #4eb100 #3ec100 #2ed100 #1ee100 #0ef100 #00ff00"}
  c["gist_rainbow"] = {genre = "continue", c = "#ff0029 #ff0200 #ff2d00 #ff5800 #ff8400 #ffaf00 #ffda00 #f9ff00 #cdff00 #a2ff00 #77ff00 #4cff00 #20ff00 #00ff0b #00ff36 #00ff61 #00ff8c #00ffb7 #00ffe2 #00f1ff #00c6ff #009aff #006fff #0043ff #0018ff #1400ff #3f00ff #6b00ff #9600ff #c200ff #ed00ff #ff00e5 #ff00bf"}
  c["rainbow"] = {genre = "continue", c = "#8000ff #7019ff #6032fe #504afc #4062fa #3079f7 #208ef4 #10a2f0 #00b5eb #10c6e6 #20d5e1 #30e1da #40ecd4 #50f4cc #60fac5 #70febc #80ffb4 #90feab #a0faa1 #b0f397 #c0eb8d #d0e082 #e0d377 #f0c46c #ffb360 #ffa055 #ff8c49 #ff763d #ff5f30 #ff4724 #ff2f18 #ff160b #ff0000"}
  c["jet"] = {genre = "continue", c = "#000080 #0000a4 #0000c8 #0000ed #0000ff #0020ff #0040ff #0060ff #0080ff #00a0ff #00c0ff #00e0fb #16ffe1 #30ffc7 #49ffad #63ff94 #7dff7a #97ff60 #b1ff46 #caff2c #e4ff13 #feed00 #ffd000 #ffb200 #ff9400 #ff7700 #ff5900 #ff3b00 #ff1e00 #e80000 #c40000 #9f0000 #800000"}
  c["turbo"] = {genre = "continue", c = "#30123b #392a73 #4040a2 #4456c7 #466be3 #4680f6 #4294ff #37a8fa #28bceb #1ccdd8 #18ddc2 #1fe9af #32f298 #4ef97d #6dfe62 #8bff4b #a4fc3c #b9f635 #cdec34 #dfdf37 #eecf3a #f8be39 #fdac34 #fe962b #fb7e21 #f46617 #eb500e #df3f08 #d02f05 #be2102 #a91601 #920b01 #7a0403"}
  c["nipy_spectral"] = {genre = "continue", c = "#000000 #4b0055 #7b008c #860097 #4300a2 #0000b1 #0000d1 #002fdd #0078dd #008ddd #009ecf #00a8af #00aa98 #00a773 #009d1d #00a700 #00bc00 #00d200 #00e700 #00fc00 #67ff00 #c4fc00 #e4f100 #f5df00 #ffc900 #ffa900 #ff6900 #ff0900 #ec0000 #da0000 #cf0000 #cc5c5c #cccccc"}
  c["tab10"] = {genre = "qualitative", c = "#1f77b4 #ff7f0e #2ca02c #d62728 #9467bd #8c564b #e377c2 #7f7f7f #bcbd22 #17becf"}
  c["tab20"] = {genre = "qualitative", c = "#1f77b4 #aec7e8 #ff7f0e #ffbb78 #2ca02c #98df8a #d62728 #ff9896 #9467bd #c5b0d5 #8c564b #c49c94 #e377c2 #f7b6d2 #7f7f7f #c7c7c7 #bcbd22 #dbdb8d #17becf #9edae5"}
  c["tab20b"] = {genre = "qualitative", c = "#393b79 #5254a3 #6b6ecf #9c9ede #637939 #8ca252 #b5cf6b #cedb9c #8c6d31 #bd9e39 #e7ba52 #e7cb94 #843c39 #ad494a #d6616b #e7969c #7b4173 #a55194 #ce6dbd #de9ed6"}
  c["tab20c"] = {genre = "qualitative", c = "#3182bd #6baed6 #9ecae1 #c6dbef #e6550d #fd8d3c #fdae6b #fdd0a2 #31a354 #74c476 #a1d99b #c7e9c0 #756bb1 #9e9ac8 #bcbddc #dadaeb #636363 #969696 #bdbdbd #d9d9d9"}
  c["pastel1"] = {genre = "qualitative", c = "#fbb4ae #b3cde3 #ccebc5 #decbe4 #fed9a6 #ffffcc #e5d8bd #fddaec #f2f2f2"}
  c["pastel2"] = {genre = "qualitative", c = "#b3e2cd #fdcdac #cbd5e8 #f4cae4 #e6f5c9 #fff2ae #f1e2cc #cccccc"}
  c["paired"] = {genre = "qualitative", c = "#a6cee3 #1f78b4 #b2df8a #33a02c #fb9a99 #e31a1c #fdbf6f #ff7f00 #cab2d6 #6a3d9a #ffff99 #b15928"}
  c["accent"] = {genre = "qualitative", c = "#7fc97f #beaed4 #fdc086 #ffff99 #386cb0 #f0027f #bf5b17 #666666"}
  c["dark2"] = {genre = "qualitative", c = "#1b9e77 #d95f02 #7570b3 #e7298a #66a61e #e6ab02 #a6761d #666666"}
  c["set1"] = {genre = "qualitative", c = "#e41a1c #377eb8 #4daf4a #984ea3 #ff7f00 #ffff33 #a65628 #f781bf #999999"}
  c["set2"] = {genre = "qualitative", c = "#66c2a5 #fc8d62 #8da0cb #e78ac3 #a6d854 #ffd92f #e5c494 #b3b3b3"}
  c["set3"] = {genre = "qualitative", c = "#8dd3c7 #ffffb3 #bebada #fb8072 #80b1d3 #fdb462 #b3de69 #fccde5 #d9d9d9 #bc80bd #ccebc5 #ffed6f"}
retourner c

fonction MPL_STYLES_DONNEES()
  locale s = {}
  locale d = nul
  d = {}
  d["axes.axisbelow"] = "True"
  d["axes.edgecolor"] = "white"
  d["axes.facecolor"] = "#E5E5E5"
  d["axes.grid"] = "True"
  d["axes.labelcolor"] = "#555555"
  d["axes.labelsize"] = "large"
  d["axes.linewidth"] = "1.0"
  d["axes.prop_cycle"] = "#e24a33 #348abd #988ed5 #777777 #fbc15e #8eba42 #ffb5b8"
  d["axes.titlesize"] = "x-large"
  d["figure.facecolor"] = "white"
  d["font.size"] = "10.0"
  d["grid.color"] = "white"
  d["grid.linestyle"] = "-"
  d["patch.edgecolor"] = "#EEEEEE"
  d["patch.facecolor"] = "#348ABD"
  d["xtick.color"] = "#555555"
  d["xtick.direction"] = "out"
  d["ytick.color"] = "#555555"
  d["ytick.direction"] = "out"
  s["ggplot"] = d
  d = {}
  d["axes.axisbelow"] = "True"
  d["axes.edgecolor"] = "white"
  d["axes.facecolor"] = "#EAEAF2"
  d["axes.grid"] = "True"
  d["axes.labelcolor"] = ".15"
  d["axes.labelsize"] = "11.0"
  d["axes.linewidth"] = "0.0"
  d["axes.prop_cycle"] = "#4c72b0 #55a868 #c44e52 #8172b2 #ccb974 #64b5cd"
  d["axes.titlesize"] = "12.0"
  d["figure.facecolor"] = "white"
  d["grid.color"] = "white"
  d["grid.linestyle"] = "-"
  d["grid.linewidth"] = "1.0"
  d["image.cmap"] = "Greys"
  d["legend.frameon"] = "False"
  d["lines.linewidth"] = "1.75"
  d["lines.markersize"] = "7.0"
  d["patch.facecolor"] = "#4C72B0"
  d["text.color"] = ".15"
  d["xtick.color"] = ".15"
  d["xtick.direction"] = "out"
  d["xtick.major.size"] = "0.0"
  d["ytick.color"] = ".15"
  d["ytick.direction"] = "out"
  d["ytick.major.size"] = "0.0"
  s["seaborn"] = d
  d = {}
  d["axes.axisbelow"] = "True"
  d["axes.edgecolor"] = "white"
  d["axes.facecolor"] = "#EAEAF2"
  d["axes.grid"] = "True"
  d["axes.labelcolor"] = ".15"
  d["axes.linewidth"] = "0.0"
  d["figure.facecolor"] = "white"
  d["grid.color"] = "white"
  d["grid.linestyle"] = "-"
  d["image.cmap"] = "Greys"
  d["legend.frameon"] = "False"
  d["text.color"] = ".15"
  d["xtick.color"] = ".15"
  d["xtick.direction"] = "out"
  d["xtick.major.size"] = "0.0"
  d["ytick.color"] = ".15"
  d["ytick.direction"] = "out"
  d["ytick.major.size"] = "0.0"
  s["seaborn-darkgrid"] = d
  d = {}
  d["axes.axisbelow"] = "True"
  d["axes.edgecolor"] = ".8"
  d["axes.facecolor"] = "white"
  d["axes.grid"] = "True"
  d["axes.labelcolor"] = ".15"
  d["axes.linewidth"] = "1.0"
  d["figure.facecolor"] = "white"
  d["grid.color"] = ".8"
  d["grid.linestyle"] = "-"
  d["image.cmap"] = "Greys"
  d["legend.frameon"] = "False"
  d["text.color"] = ".15"
  d["xtick.color"] = ".15"
  d["xtick.direction"] = "out"
  d["xtick.major.size"] = "0.0"
  d["ytick.color"] = ".15"
  d["ytick.direction"] = "out"
  d["ytick.major.size"] = "0.0"
  s["seaborn-whitegrid"] = d
  d = {}
  d["axes.axisbelow"] = "True"
  d["axes.edgecolor"] = "white"
  d["axes.facecolor"] = "#EAEAF2"
  d["axes.grid"] = "False"
  d["axes.labelcolor"] = ".15"
  d["axes.linewidth"] = "0.0"
  d["figure.facecolor"] = "white"
  d["grid.color"] = "white"
  d["grid.linestyle"] = "-"
  d["image.cmap"] = "Greys"
  d["legend.frameon"] = "False"
  d["text.color"] = ".15"
  d["xtick.color"] = ".15"
  d["xtick.direction"] = "out"
  d["xtick.major.size"] = "0.0"
  d["ytick.color"] = ".15"
  d["ytick.direction"] = "out"
  d["ytick.major.size"] = "0.0"
  s["seaborn-dark"] = d
  d = {}
  d["axes.axisbelow"] = "True"
  d["axes.edgecolor"] = ".15"
  d["axes.facecolor"] = "white"
  d["axes.grid"] = "False"
  d["axes.labelcolor"] = ".15"
  d["axes.linewidth"] = "1.25"
  d["figure.facecolor"] = "white"
  d["grid.color"] = ".8"
  d["grid.linestyle"] = "-"
  d["image.cmap"] = "Greys"
  d["legend.frameon"] = "False"
  d["text.color"] = ".15"
  d["xtick.color"] = ".15"
  d["xtick.direction"] = "out"
  d["xtick.major.size"] = "0.0"
  d["ytick.color"] = ".15"
  d["ytick.direction"] = "out"
  d["ytick.major.size"] = "0.0"
  s["seaborn-white"] = d
  d = {}
  d["axes.axisbelow"] = "True"
  d["axes.edgecolor"] = ".15"
  d["axes.facecolor"] = "white"
  d["axes.grid"] = "False"
  d["axes.labelcolor"] = ".15"
  d["axes.linewidth"] = "1.25"
  d["figure.facecolor"] = "white"
  d["grid.color"] = ".8"
  d["grid.linestyle"] = "-"
  d["image.cmap"] = "Greys"
  d["legend.frameon"] = "False"
  d["text.color"] = ".15"
  d["xtick.color"] = ".15"
  d["xtick.direction"] = "out"
  d["xtick.major.size"] = "6.0"
  d["ytick.color"] = ".15"
  d["ytick.direction"] = "out"
  d["ytick.major.size"] = "6.0"
  s["seaborn-ticks"] = d
  d = {}
  d["axes.edgecolor"] = "white"
  d["axes.facecolor"] = "black"
  d["axes.labelcolor"] = "white"
  d["axes.prop_cycle"] = "#8dd3c7 #feffb3 #bfbbd9 #fa8174 #81b1d2 #fdb462 #b3de69 #bc82bd #ccebc4 #ffed6f"
  d["figure.facecolor"] = "black"
  d["grid.color"] = "white"
  d["patch.edgecolor"] = "white"
  d["text.color"] = "white"
  d["xtick.color"] = "white"
  d["ytick.color"] = "white"
  s["dark_background"] = d
  d = {}
  d["axes.edgecolor"] = "#bcbcbc"
  d["axes.facecolor"] = "#eeeeee"
  d["axes.grid"] = "True"
  d["axes.labelsize"] = "large"
  d["axes.prop_cycle"] = "#348abd #a60628 #7a68a6 #467821 #d55e00 #cc79a7 #56b4e9 #009e73 #f0e442 #0072b2"
  d["axes.titlesize"] = "x-large"
  d["grid.color"] = "#b2b2b2"
  d["grid.linestyle"] = "--"
  d["grid.linewidth"] = "0.5"
  d["lines.linewidth"] = "2.0"
  d["patch.edgecolor"] = "#eeeeee"
  d["patch.facecolor"] = "blue"
  d["xtick.direction"] = "in"
  d["ytick.direction"] = "in"
  s["bmh"] = d
  d = {}
  d["axes.axisbelow"] = "True"
  d["axes.edgecolor"] = "#f0f0f0"
  d["axes.facecolor"] = "#f0f0f0"
  d["axes.grid"] = "True"
  d["axes.labelsize"] = "large"
  d["axes.linewidth"] = "3.0"
  d["axes.prop_cycle"] = "#008fd5 #fc4f30 #e5ae38 #6d904f #8b8b8b #810f7c"
  d["axes.titlesize"] = "x-large"
  d["figure.facecolor"] = "#f0f0f0"
  d["font.size"] = "14.0"
  d["grid.color"] = "#cbcbcb"
  d["grid.linestyle"] = "-"
  d["grid.linewidth"] = "1.0"
  d["lines.linewidth"] = "4.0"
  d["patch.edgecolor"] = "#f0f0f0"
  d["xtick.major.size"] = "0.0"
  d["ytick.major.size"] = "0.0"
  s["fivethirtyeight"] = d
  d = {}
  d["axes.axisbelow"] = "False"
  d["axes.edgecolor"] = "k"
  d["axes.facecolor"] = "w"
  d["axes.grid"] = "False"
  d["axes.grid.axis"] = "both"
  d["axes.labelcolor"] = "k"
  d["axes.labelsize"] = "medium"
  d["axes.linewidth"] = "1.0"
  d["axes.prop_cycle"] = "#0000ff #008000 #ff0000 #00bfbf #bf00bf #bfbf00 #000000"
  d["axes.spines.right"] = "True"
  d["axes.spines.top"] = "True"
  d["axes.titlesize"] = "large"
  d["axes.titleweight"] = "normal"
  d["figure.facecolor"] = "0.75"
  d["figure.titlesize"] = "medium"
  d["font.size"] = "12.0"
  d["grid.alpha"] = "1.0"
  d["grid.color"] = "k"
  d["grid.linestyle"] = ":"
  d["grid.linewidth"] = "0.5"
  d["image.cmap"] = "jet"
  d["legend.edgecolor"] = "inherit"
  d["legend.facecolor"] = "inherit"
  d["legend.frameon"] = "True"
  d["lines.linewidth"] = "1.0"
  d["lines.markersize"] = "6.0"
  d["patch.edgecolor"] = "k"
  d["patch.facecolor"] = "b"
  d["text.color"] = "k"
  d["xtick.color"] = "k"
  d["xtick.direction"] = "in"
  d["xtick.major.size"] = "4.0"
  d["ytick.color"] = "k"
  d["ytick.direction"] = "in"
  d["ytick.major.size"] = "4.0"
  s["classic"] = d
  d = {}
  d["axes.edgecolor"] = "black"
  d["axes.facecolor"] = "white"
  d["axes.labelcolor"] = "black"
  d["axes.prop_cycle"] = "#000000 #666666 #999999 #b2b2b2"
  d["figure.facecolor"] = "0.75"
  d["grid.color"] = "black"
  d["image.cmap"] = "gray"
  d["patch.edgecolor"] = "black"
  d["patch.facecolor"] = "gray"
  d["text.color"] = "black"
  d["xtick.color"] = "black"
  d["ytick.color"] = "black"
  s["grayscale"] = d
  d = {}
  d["axes.axisbelow"] = "True"
  d["axes.edgecolor"] = "#eee8d5"
  d["axes.facecolor"] = "#eee8d5"
  d["axes.grid"] = "True"
  d["axes.labelcolor"] = "#657b83"
  d["axes.labelsize"] = "12.0"
  d["axes.prop_cycle"] = "#268bd2 #2aa198 #859900 #b58900 #cb4b16 #dc322f #d33682 #6c71c4"
  d["axes.titlesize"] = "16.0"
  d["figure.facecolor"] = "#FDF6E3"
  d["grid.color"] = "#fdf6e3"
  d["grid.linestyle"] = "-"
  d["grid.linewidth"] = "1.0"
  d["lines.linewidth"] = "2.0"
  d["xtick.color"] = "#657b83"
  d["xtick.direction"] = "out"
  d["ytick.color"] = "#657b83"
  d["ytick.direction"] = "out"
  s["solarize_light2"] = d
  d = {}
  d["axes.prop_cycle"] = "#006ba4 #ff800e #ababab #595959 #5f9ed1 #c85200 #898989 #a2c8ec #ffbc79 #cfcfcf"
  d["patch.facecolor"] = "#006BA4"
  s["tableau-colorblind10"] = d
  d = {}
  d["axes.prop_cycle"] = "#92c6ff #97f0aa #ff9f9a #d0bbff #fffea3 #b0e0e6"
  d["patch.facecolor"] = "#92C6FF"
  s["seaborn-pastel"] = d
  d = {}
  d["axes.prop_cycle"] = "#0072b2 #009e73 #d55e00 #cc79a7 #f0e442 #56b4e9"
  d["patch.facecolor"] = "#0072B2"
  s["seaborn-colorblind"] = d
  d = {}
  d["axes.prop_cycle"] = "#4c72b0 #55a868 #c44e52 #8172b2 #ccb974 #64b5cd"
  d["patch.facecolor"] = "#4C72B0"
  s["seaborn-deep"] = d
  d = {}
  d["axes.prop_cycle"] = "#4878cf #6acc65 #d65f5f #b47cc7 #c4ad66 #77bedb"
  d["patch.facecolor"] = "#4878CF"
  s["seaborn-muted"] = d
  d = {}
  d["axes.prop_cycle"] = "#003fff #03ed3a #e8000b #8a2be2 #ffc400 #00d7ff"
  d["patch.facecolor"] = "#003FFF"
  s["seaborn-bright"] = d
  d = {}
  d["axes.prop_cycle"] = "#001c7f #017517 #8c0900 #7600a1 #b8860b #006374"
  d["patch.facecolor"] = "#001C7F"
  s["seaborn-dark-palette"] = d
  d = {}
  s["fast"] = d
  d = {}
  d["axes.prop_cycle"] = "#3f90da #ffa90e #bd1f01 #94a4a2 #832db6 #a96b59 #e76300 #b9ac70 #717581 #92dadd"
  d["patch.facecolor"] = "#3f90da"
  s["petroff10"] = d
retourner s
