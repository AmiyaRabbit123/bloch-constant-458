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
public import Bloch.Tiles.T008
public import Bloch.Tiles.T009
public import Bloch.Tiles.T010
public import Bloch.Tiles.T012
public import Bloch.Tiles.T014
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T022
public import Bloch.Tiles.T026
public import Bloch.Tiles.T029

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 6 covered, 0 excluded, 594 arcs.
private theorem box132_0 : Covered ⟨-68719476736, 0, 0, -304405807104, -28991029248⟩ ⟨-68182605824, 7108170874, 1777042718, -289910292480, -14495514624⟩ :=
  Cache.leaf (-19854255) (-7768794952) [arc369,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc80,arc36,arc26,arc131,arc64,arc85,arc2,arc81,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc162,arc100,arc60,arc146,arc643,arc1211,arc662,arc760,arc6527,arc6703,arc3040,arc1013,arc350,arc69,arc78,arc33,arc6,arc129,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc992,arc565,arc732,arc1758,arc847,arc2006,arc39,arc44,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc179,arc552,arc1238,arc6355,arc3109,arc2740,arc2461,arc2670,arc2876,arc374,arc341,arc351,arc326,arc712,arc734] (by decide +kernel)

private theorem box132_1 : Covered ⟨-68182605824, 0, 0, -304405807104, -28991029248⟩ ⟨-67645734912, 7108170874, 1777042718, -289910292480, -14495514624⟩ :=
  Cache.leaf (-27802382) (-7734908155) [arc334,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc80,arc36,arc26,arc131,arc64,arc85,arc2,arc81,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc162,arc100,arc60,arc978,arc8476,arc10205,arc69,arc78,arc33,arc6,arc129,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc992,arc701,arc739,arc780,arc795,arc623,arc647,arc665,arc545,arc575,arc591,arc485,arc501,arc519,arc469,arc497,arc522,arc500,arc515,arc542,arc520,arc579,arc655,arc589,arc504,arc455,arc417,arc395,arc337,arc342,arc3732,arc1086,arc1002,arc1390,arc1003,arc744,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc179,arc1985,arc932] (by decide +kernel)

private theorem box132_2 : Covered ⟨-68719476736, 0, 0, -304405807104, -28991029248⟩ ⟨-67645734912, 7108170874, 1777042718, -289910292480, -14495514624⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -304405807104, -28991029248⟩ ⟨-67645734912, 7108170874, 1777042718, -289910292480, -14495514624⟩ 0 (-68182605824) box132_0 box132_1

private theorem box132_3 : Covered ⟨-68719476736, 0, 0, -304405807104, -14495514624⟩ ⟨-68182605824, 7108170874, 1777042718, -289910292480, 0⟩ :=
  Cache.leaf 36866088 (-7761336529) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc1211,arc662,arc760,arc985,arc1089,arc7609,arc5446,arc350,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc620,arc531,arc847,arc2006,arc39,arc44,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc179,arc549,arc727,arc2670,arc2876,arc2787,arc2948,arc3476,arc326,arc353,arc385,arc354,arc708,arc281] (by decide +kernel)

private theorem box132_4 : Covered ⟨-68182605824, 0, 0, -304405807104, -14495514624⟩ ⟨-67645734912, 7108170874, 1777042718, -289910292480, 0⟩ :=
  Cache.leaf 33569843 (-7735140839) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc987,arc10205,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc318,arc565,arc973,arc1824,arc1591,arc4015,arc1409,arc278,arc259,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc2444,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc130,arc932] (by decide +kernel)

private theorem box132_5 : Covered ⟨-68719476736, 0, 0, -304405807104, -14495514624⟩ ⟨-67645734912, 7108170874, 1777042718, -289910292480, 0⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -304405807104, -14495514624⟩ ⟨-67645734912, 7108170874, 1777042718, -289910292480, 0⟩ 0 (-68182605824) box132_3 box132_4

private theorem box132_6 : Covered ⟨-68719476736, 0, 0, -304405807104, -28991029248⟩ ⟨-67645734912, 7108170874, 1777042718, -289910292480, 0⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -304405807104, -28991029248⟩ ⟨-67645734912, 7108170874, 1777042718, -289910292480, 0⟩ 4 (-14495514624) box132_2 box132_5

private theorem box132_7 : Covered ⟨-68719476736, 0, 1777042718, -304405807104, -28991029248⟩ ⟨-67645734912, 7108170874, 3554085437, -289910292480, -14495514624⟩ :=
  Cache.leaf (-14825792) (-7699925147) [arc369,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc80,arc36,arc26,arc131,arc64,arc85,arc2,arc81,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc162,arc100,arc60,arc978,arc987,arc10205,arc69,arc78,arc33,arc6,arc129,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc318,arc1231,arc1209,arc1210,arc914,arc979,arc1017,arc739,arc780,arc795,arc623,arc647,arc665,arc545,arc575,arc591,arc485,arc501,arc519,arc469,arc497,arc522,arc500,arc515,arc542,arc520,arc579,arc655,arc589,arc504,arc455,arc417,arc395,arc337,arc342,arc338,arc335,arc298,arc278,arc259,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc1737,arc449,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc179,arc552,arc1238,arc1082,arc1434,arc1922,arc3109,arc2740,arc2461,arc2670,arc435,arc374,arc341,arc351,arc326,arc353,arc385,arc354,arc427,arc11487,arc7097,arc4895] (by decide +kernel)

private theorem box132_8 : Covered ⟨-68719476736, 0, 1777042718, -304405807104, -14495514624⟩ ⟨-67645734912, 7108170874, 3554085437, -289910292480, 0⟩ :=
  Cache.leaf 26672965 (-7707318349) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc723,arc867,arc965,arc662,arc760,arc985,arc1089,arc1243,arc5446,arc3136,arc1512,arc69,arc78,arc33,arc6,arc129,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc318,arc701,arc1408,arc545,arc575,arc591,arc485,arc501,arc519,arc469,arc497,arc522,arc500,arc515,arc542,arc520,arc579,arc655,arc660,arc918,arc1138,arc1194,arc1429,arc337,arc342,arc338,arc335,arc1409,arc278,arc259,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc1379,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc130,arc932] (by decide +kernel)

private theorem box132_9 : Covered ⟨-68719476736, 0, 1777042718, -304405807104, -28991029248⟩ ⟨-67645734912, 7108170874, 3554085437, -289910292480, 0⟩ :=
  @joinChecked ⟨-68719476736, 0, 1777042718, -304405807104, -28991029248⟩ ⟨-67645734912, 7108170874, 3554085437, -289910292480, 0⟩ 4 (-14495514624) box132_7 box132_8

private theorem box132_10 : Covered ⟨-68719476736, 0, 0, -304405807104, -28991029248⟩ ⟨-67645734912, 7108170874, 3554085437, -289910292480, 0⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -304405807104, -28991029248⟩ ⟨-67645734912, 7108170874, 3554085437, -289910292480, 0⟩ 2 1777042718 box132_6 box132_9

theorem part132 : Covered ⟨-68719476736, 0, 0, -304405807104, -28991029248⟩ ⟨-67645734912, 7108170874, 3554085437, -289910292480, 0⟩ := box132_10

end C57a.Bloch
