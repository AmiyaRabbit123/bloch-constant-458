module

public import Bloch.Composition
public import Bloch.Tiles.T000
public import Bloch.Tiles.T001
public import Bloch.Tiles.T002
public import Bloch.Tiles.T003
public import Bloch.Tiles.T004
public import Bloch.Tiles.T005
public import Bloch.Tiles.T006
public import Bloch.Tiles.T007
public import Bloch.Tiles.T009
public import Bloch.Tiles.T010
public import Bloch.Tiles.T017
public import Bloch.Tiles.T025
public import Bloch.Tiles.T032

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 8 covered, 0 excluded, 851 arcs.
private theorem box58_0 : Covered ⟨-68451041280, 0, 0, -333396836352, -28991029248⟩ ⟨-68182605824, 1777042718, 888521359, -329772957696, -21743271936⟩ :=
  Cache.leaf (-71782207) (-7661794433) [arc369,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc80,arc36,arc26,arc131,arc64,arc85,arc2,arc81,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc162,arc100,arc60,arc978,arc987,arc174,arc69,arc78,arc33,arc6,arc129,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc318,arc6698,arc12392,arc979,arc1017,arc739,arc780,arc795,arc623,arc647,arc665,arc545,arc575,arc591,arc485,arc501,arc519,arc469,arc497,arc522,arc500,arc515,arc542,arc520,arc579,arc655,arc660,arc504,arc455,arc417,arc395,arc337,arc342,arc338,arc335,arc298,arc278,arc259,arc1002,arc508,arc149,arc39,arc44,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc179,arc549,arc725,arc1069,arc598,arc470,arc435,arc374,arc341,arc351,arc326,arc353,arc385,arc354,arc427,arc467,arc3675,arc4203,arc1778] (by decide +kernel)

private theorem box58_1 : Covered ⟨-68451041280, 1777042718, 0, -333396836352, -28991029248⟩ ⟨-68182605824, 3554085437, 888521359, -329772957696, -21743271936⟩ :=
  Cache.leaf (-44179954) (-7665638476) [arc369,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc80,arc36,arc26,arc131,arc64,arc20,arc2,arc81,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc162,arc100,arc60,arc566,arc1221,arc2107,arc723,arc867,arc965,arc662,arc760,arc985,arc2331,arc1313,arc350,arc69,arc78,arc33,arc6,arc129,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc318,arc701,arc1528,arc623,arc647,arc665,arc545,arc575,arc591,arc485,arc501,arc519,arc469,arc497,arc522,arc500,arc515,arc542,arc520,arc579,arc655,arc660,arc504,arc455,arc417,arc395,arc337,arc342,arc338,arc335,arc298,arc278,arc259,arc225,arc2814,arc508,arc149,arc39,arc44,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc179,arc549,arc1259,arc606,arc148] (by decide +kernel)

private theorem box58_2 : Covered ⟨-68451041280, 0, 0, -333396836352, -28991029248⟩ ⟨-68182605824, 3554085437, 888521359, -329772957696, -21743271936⟩ :=
  @joinChecked ⟨-68451041280, 0, 0, -333396836352, -28991029248⟩ ⟨-68182605824, 3554085437, 888521359, -329772957696, -21743271936⟩ 1 1777042718 box58_0 box58_1

private theorem box58_3 : Covered ⟨-68451041280, 0, 0, -333396836352, -21743271936⟩ ⟨-68182605824, 1777042718, 888521359, -329772957696, -14495514624⟩ :=
  Cache.leaf (-46510391) (-7666523239) [arc369,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc80,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc162,arc100,arc60,arc978,arc987,arc174,arc69,arc78,arc33,arc6,arc129,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc318,arc3852,arc1528,arc623,arc647,arc665,arc545,arc575,arc591,arc485,arc501,arc519,arc469,arc497,arc522,arc500,arc515,arc542,arc520,arc579,arc655,arc660,arc918,arc1138,arc417,arc395,arc337,arc342,arc338,arc335,arc298,arc278,arc259,arc225,arc235,arc230,arc1390,arc1003,arc149,arc39,arc44,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc179,arc549,arc725,arc1069,arc1668,arc912,arc435,arc374,arc341,arc351,arc326,arc353,arc385,arc354,arc427,arc467,arc436,arc535,arc2203,arc1778] (by decide +kernel)

private theorem box58_4 : Covered ⟨-68451041280, 1777042718, 0, -333396836352, -21743271936⟩ ⟨-68182605824, 3554085437, 888521359, -329772957696, -14495514624⟩ :=
  Cache.leaf (-21463577) (-7671018525) [arc369,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc80,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc162,arc100,arc60,arc146,arc643,arc723,arc867,arc965,arc662,arc760,arc985,arc2331,arc1313,arc350,arc69,arc78,arc33,arc6,arc129,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc318,arc3852,arc1408,arc545,arc575,arc591,arc485,arc501,arc519,arc469,arc497,arc522,arc500,arc515,arc542,arc520,arc579,arc655,arc660,arc918,arc1138,arc1194,arc395,arc337,arc342,arc338,arc335,arc298,arc278,arc259,arc225,arc235,arc230,arc220,arc3007,arc1003,arc149,arc39,arc44,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc130,arc421,arc148] (by decide +kernel)

private theorem box58_5 : Covered ⟨-68451041280, 0, 0, -333396836352, -21743271936⟩ ⟨-68182605824, 3554085437, 888521359, -329772957696, -14495514624⟩ :=
  @joinChecked ⟨-68451041280, 0, 0, -333396836352, -21743271936⟩ ⟨-68182605824, 3554085437, 888521359, -329772957696, -14495514624⟩ 1 1777042718 box58_3 box58_4

private theorem box58_6 : Covered ⟨-68451041280, 0, 0, -333396836352, -28991029248⟩ ⟨-68182605824, 3554085437, 888521359, -329772957696, -14495514624⟩ :=
  @joinChecked ⟨-68451041280, 0, 0, -333396836352, -28991029248⟩ ⟨-68182605824, 3554085437, 888521359, -329772957696, -14495514624⟩ 4 (-21743271936) box58_2 box58_5

private theorem box58_7 : Covered ⟨-68451041280, 0, 0, -329772957696, -28991029248⟩ ⟨-68182605824, 1777042718, 888521359, -326149079040, -21743271936⟩ :=
  Cache.leaf (-66245289) (-7677133420) [arc369,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc80,arc36,arc26,arc131,arc64,arc85,arc2,arc81,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc162,arc100,arc60,arc978,arc1332,arc69,arc78,arc33,arc6,arc129,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc318,arc701,arc739,arc780,arc795,arc623,arc647,arc665,arc545,arc575,arc591,arc485,arc501,arc519,arc469,arc497,arc522,arc500,arc515,arc542,arc520,arc579,arc655,arc660,arc504,arc455,arc417,arc395,arc337,arc342,arc3732,arc1086,arc1002,arc508,arc149,arc39,arc44,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc179,arc549,arc725,arc1069,arc598,arc470,arc435,arc374,arc341,arc351,arc326,arc353,arc385,arc354,arc708,arc1778] (by decide +kernel)

private theorem box58_8 : Covered ⟨-68451041280, 1777042718, 0, -329772957696, -28991029248⟩ ⟨-68182605824, 3554085437, 888521359, -326149079040, -21743271936⟩ :=
  Cache.leaf (-49703904) (-7679025474) [arc334,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc80,arc36,arc26,arc131,arc64,arc85,arc2,arc81,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc162,arc100,arc60,arc566,arc643,arc723,arc867,arc965,arc662,arc760,arc985,arc174,arc69,arc78,arc33,arc6,arc129,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc318,arc701,arc1408,arc545,arc9693,arc485,arc501,arc519,arc469,arc497,arc522,arc500,arc515,arc542,arc520,arc579,arc655,arc660,arc504,arc455,arc417,arc395,arc337,arc342,arc3732,arc1086,arc1002,arc508,arc149,arc39,arc44,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc130,arc421,arc148] (by decide +kernel)

private theorem box58_9 : Covered ⟨-68451041280, 0, 0, -329772957696, -28991029248⟩ ⟨-68182605824, 3554085437, 888521359, -326149079040, -21743271936⟩ :=
  @joinChecked ⟨-68451041280, 0, 0, -329772957696, -28991029248⟩ ⟨-68182605824, 3554085437, 888521359, -326149079040, -21743271936⟩ 1 1777042718 box58_7 box58_8

private theorem box58_10 : Covered ⟨-68451041280, 0, 0, -329772957696, -21743271936⟩ ⟨-68182605824, 1777042718, 888521359, -326149079040, -14495514624⟩ :=
  Cache.leaf (-39519404) (-7682850876) [arc369,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc80,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc162,arc100,arc197,arc978,arc1332,arc69,arc78,arc33,arc6,arc129,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc318,arc701,arc1408,arc545,arc575,arc591,arc485,arc501,arc519,arc469,arc497,arc522,arc500,arc515,arc542,arc520,arc579,arc655,arc660,arc918,arc1138,arc417,arc395,arc337,arc342,arc338,arc335,arc298,arc278,arc259,arc1002,arc508,arc149,arc39,arc44,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc130,arc727,arc912,arc435,arc374,arc341,arc351,arc326,arc353,arc385,arc354,arc708,arc281] (by decide +kernel)

private theorem box58_11 : Covered ⟨-68451041280, 1777042718, 0, -329772957696, -21743271936⟩ ⟨-68182605824, 3554085437, 888521359, -326149079040, -14495514624⟩ :=
  Cache.leaf (-22195029) (-7681171629) [arc369,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc80,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc162,arc100,arc60,arc146,arc643,arc1211,arc662,arc760,arc985,arc2331,arc1313,arc350,arc69,arc78,arc33,arc6,arc129,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc318,arc565,arc1503,arc4137,arc469,arc497,arc522,arc500,arc515,arc542,arc520,arc579,arc655,arc660,arc918,arc1138,arc417,arc395,arc337,arc342,arc338,arc335,arc298,arc278,arc259,arc1002,arc508,arc149,arc39,arc44,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc130,arc421,arc148] (by decide +kernel)

private theorem box58_12 : Covered ⟨-68451041280, 0, 0, -329772957696, -21743271936⟩ ⟨-68182605824, 3554085437, 888521359, -326149079040, -14495514624⟩ :=
  @joinChecked ⟨-68451041280, 0, 0, -329772957696, -21743271936⟩ ⟨-68182605824, 3554085437, 888521359, -326149079040, -14495514624⟩ 1 1777042718 box58_10 box58_11

private theorem box58_13 : Covered ⟨-68451041280, 0, 0, -329772957696, -28991029248⟩ ⟨-68182605824, 3554085437, 888521359, -326149079040, -14495514624⟩ :=
  @joinChecked ⟨-68451041280, 0, 0, -329772957696, -28991029248⟩ ⟨-68182605824, 3554085437, 888521359, -326149079040, -14495514624⟩ 4 (-21743271936) box58_9 box58_12

private theorem box58_14 : Covered ⟨-68451041280, 0, 0, -333396836352, -28991029248⟩ ⟨-68182605824, 3554085437, 888521359, -326149079040, -14495514624⟩ :=
  @joinChecked ⟨-68451041280, 0, 0, -333396836352, -28991029248⟩ ⟨-68182605824, 3554085437, 888521359, -326149079040, -14495514624⟩ 3 (-329772957696) box58_6 box58_13

theorem part58 : Covered ⟨-68451041280, 0, 0, -333396836352, -28991029248⟩ ⟨-68182605824, 3554085437, 888521359, -326149079040, -14495514624⟩ := box58_14

end C57a.Bloch
