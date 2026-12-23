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
public import Bloch.Tiles.T011
public import Bloch.Tiles.T012

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 7 covered, 0 excluded, 658 arcs.
private theorem box164_0 : Covered ⟨-68719476736, 0, 0, -326149079040, 0⟩ ⟨-68451041280, 1777042718, 888521359, -322525200384, 7247757312⟩ :=
  Cache.leaf 33076701 (-7718783291) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc987,arc1111,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc318,arc565,arc973,arc1824,arc2237,arc4898,arc1194,arc1429,arc2332,arc2271,arc4081,arc3388,arc1409,arc278,arc259,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc2108,arc744,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc103,arc130,arc458,arc1291,arc1860,arc2947,arc353,arc385,arc354,arc427,arc467,arc436,arc687,arc281] (by decide +kernel)

private theorem box164_1 : Covered ⟨-68719476736, 1777042718, 0, -326149079040, 0⟩ ⟨-68451041280, 3554085437, 888521359, -322525200384, 7247757312⟩ :=
  Cache.leaf 55658501 (-7717425156) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc1211,arc662,arc760,arc985,arc1089,arc1243,arc1837,arc3136,arc1512,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc620,arc732,arc1591,arc1194,arc1429,arc2332,arc2271,arc4081,arc3388,arc1409,arc278,arc259,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc2817,arc449,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc103,arc130,arc421,arc148] (by decide +kernel)

private theorem box164_2 : Covered ⟨-68719476736, 0, 0, -326149079040, 0⟩ ⟨-68451041280, 3554085437, 888521359, -322525200384, 7247757312⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -326149079040, 0⟩ ⟨-68451041280, 3554085437, 888521359, -322525200384, 7247757312⟩ 1 1777042718 box164_0 box164_1

private theorem box164_3 : Covered ⟨-68719476736, 0, 0, -322525200384, 0⟩ ⟨-68451041280, 3554085437, 888521359, -318901321728, 7247757312⟩ :=
  Cache.leaf 45561208 (-7726296086) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc1211,arc2460,arc3592,arc350,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc620,arc732,arc1758,arc633,arc508,arc744,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc103,arc130,arc458,arc1158,arc712,arc708,arc281] (by decide +kernel)

private theorem box164_4 : Covered ⟨-68719476736, 0, 0, -326149079040, 0⟩ ⟨-68451041280, 3554085437, 888521359, -318901321728, 7247757312⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -326149079040, 0⟩ ⟨-68451041280, 3554085437, 888521359, -318901321728, 7247757312⟩ 3 (-322525200384) box164_2 box164_3

private theorem box164_5 : Covered ⟨-68719476736, 0, 888521359, -326149079040, 0⟩ ⟨-68451041280, 3554085437, 1777042718, -318901321728, 7247757312⟩ :=
  Cache.leaf 45284011 (-7699367450) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc1211,arc2460,arc1089,arc1243,arc1837,arc350,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc318,arc565,arc973,arc1824,arc2237,arc660,arc918,arc1138,arc1194,arc1429,arc2332,arc2271,arc4081,arc3388,arc1409,arc278,arc259,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc2817,arc449,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc103,arc130,arc458,arc1291,arc1860,arc2947,arc353,arc385,arc354,arc708,arc281] (by decide +kernel)

private theorem box164_6 : Covered ⟨-68719476736, 0, 0, -326149079040, 0⟩ ⟨-68451041280, 3554085437, 1777042718, -318901321728, 7247757312⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -326149079040, 0⟩ ⟨-68451041280, 3554085437, 1777042718, -318901321728, 7247757312⟩ 2 888521359 box164_4 box164_5

private theorem box164_7 : Covered ⟨-68451041280, 0, 0, -326149079040, 0⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 7247757312⟩ :=
  Cache.leaf 45516755 (-7679008024) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc987,arc1089,arc1243,arc1837,arc350,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc318,arc565,arc973,arc1824,arc520,arc579,arc655,arc660,arc918,arc1138,arc1194,arc1429,arc2332,arc2271,arc4081,arc3388,arc1409,arc278,arc259,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc449,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc103,arc130,arc458,arc1158,arc353,arc1957,arc708,arc281] (by decide +kernel)

private theorem box164_8 : Covered ⟨-68719476736, 0, 0, -326149079040, 0⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 7247757312⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -326149079040, 0⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 7247757312⟩ 0 (-68451041280) box164_6 box164_7

private theorem box164_9 : Covered ⟨-68719476736, 0, 0, -326149079040, 7247757312⟩ ⟨-68182605824, 1777042718, 1777042718, -318901321728, 14495514624⟩ :=
  Cache.leaf 58830629 (-7680142026) [arc420,arc316,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc987,arc1111,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc94,arc4,arc16,arc271,arc732,arc1591,arc1194,arc1429,arc2332,arc2271,arc4081,arc3388,arc1409,arc2542,arc259,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc2817,arc2444,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc458,arc1158,arc1454,arc385,arc354,arc427,arc467,arc436,arc535,arc576,arc538,arc640,arc3160,arc1220] (by decide +kernel)

private theorem box164_10 : Covered ⟨-68719476736, 1777042718, 0, -326149079040, 7247757312⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 14495514624⟩ :=
  Cache.leaf 82235279 (-7676990949) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc509,arc251,arc760,arc985,arc1089,arc1243,arc1837,arc2191,arc3682,arc1402,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc94,arc4,arc16,arc271,arc732,arc1591,arc4332,arc2271,arc4081,arc3388,arc1409,arc2542,arc259,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc1379,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc421,arc148] (by decide +kernel)

private theorem box164_11 : Covered ⟨-68719476736, 0, 0, -326149079040, 7247757312⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 14495514624⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -326149079040, 7247757312⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 14495514624⟩ 1 1777042718 box164_9 box164_10

private theorem box164_12 : Covered ⟨-68719476736, 0, 0, -326149079040, 0⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 14495514624⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -326149079040, 0⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 14495514624⟩ 4 7247757312 box164_8 box164_11

theorem part164 : Covered ⟨-68719476736, 0, 0, -326149079040, 0⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 14495514624⟩ := box164_12

end C57a.Bloch
