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
public import Bloch.Tiles.T014
public import Bloch.Tiles.T015
public import Bloch.Tiles.T019
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T024
public import Bloch.Tiles.T029
public import Bloch.Tiles.T044

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 7 covered, 0 excluded, 580 arcs.
private theorem box25_0 : Covered ⟨-67645734912, 0, 0, -318901321728, -86973087744⟩ ⟨-66571993088, 3554085437, 3554085437, -289910292480, -72477573120⟩ :=
  Cache.leaf (-224384873) (-7441057081) [arc823,arc393,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc237,arc80,arc36,arc26,arc437,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc19,arc31,arc65,arc28,arc34,arc56,arc100,arc896,arc978,arc1051,arc352,arc171,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc1189,arc4661,arc3472,arc3672,arc4010,arc3346,arc3381,arc3382,arc3036,arc3103,arc3134,arc8134,arc8829,arc7328,arc1931,arc822,arc809,arc39,arc91,arc29,arc13,arc25,arc41,arc312,arc40,arc32,arc58,arc605,arc382,arc1707,arc3554,arc3105,arc3555,arc3102,arc2738,arc2538,arc2296,arc2003,arc1902,arc1623,arc1562,arc1549,arc3515,arc3516,arc3420,arc3158,arc8131,arc2067,arc632] (by decide +kernel)

private theorem box25_1 : Covered ⟨-67645734912, 3554085437, 0, -318901321728, -86973087744⟩ ⟨-66571993088, 7108170874, 3554085437, -289910292480, -72477573120⟩ :=
  Cache.leaf (-191879655) (-7459614367) [arc823,arc393,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc237,arc80,arc36,arc26,arc35,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc19,arc31,arc65,arc28,arc34,arc56,arc90,arc896,arc566,arc3729,arc2268,arc2316,arc2423,arc1044,arc1045,arc1022,arc921,arc894,arc843,arc7592,arc3474,arc840,arc174,arc352,arc171,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc16,arc992,arc565,arc822,arc809,arc39,arc91,arc29,arc13,arc25,arc41,arc312,arc40,arc32,arc58,arc605,arc382,arc1609,arc1095] (by decide +kernel)

private theorem box25_2 : Covered ⟨-67645734912, 0, 0, -318901321728, -86973087744⟩ ⟨-66571993088, 7108170874, 3554085437, -289910292480, -72477573120⟩ :=
  @joinChecked ⟨-67645734912, 0, 0, -318901321728, -86973087744⟩ ⟨-66571993088, 7108170874, 3554085437, -289910292480, -72477573120⟩ 1 3554085437 box25_0 box25_1

private theorem box25_3 : Covered ⟨-67645734912, 0, 0, -318901321728, -72477573120⟩ ⟨-66571993088, 3554085437, 3554085437, -304405807104, -57982058496⟩ :=
  Cache.leaf (-182314472) (-7470904471) [arc823,arc393,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc80,arc36,arc26,arc437,arc17,arc20,arc2,arc81,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc56,arc100,arc896,arc978,arc1363,arc352,arc171,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc16,arc3799,arc4738,arc2781,arc2540,arc2174,arc2074,arc1968,arc1563,arc1521,arc1491,arc1231,arc1209,arc1210,arc914,arc979,arc1017,arc739,arc780,arc795,arc623,arc647,arc5438,arc7593,arc2759,arc1352,arc809,arc39,arc91,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc382,arc179,arc2093,arc2284,arc2352,arc2003,arc1902,arc1623,arc1562,arc1549,arc1446,arc1508,arc1498,arc1428,arc1590,arc1757,arc3003,arc4569,arc2067,arc632] (by decide +kernel)

private theorem box25_4 : Covered ⟨-67645734912, 3554085437, 0, -318901321728, -72477573120⟩ ⟨-66571993088, 7108170874, 3554085437, -304405807104, -57982058496⟩ :=
  Cache.leaf (-146516301) (-7494629600) [arc823,arc393,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc80,arc36,arc26,arc437,arc17,arc20,arc2,arc81,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc56,arc100,arc896,arc566,arc1221,arc1787,arc1921,arc1996,arc1445,arc1550,arc843,arc705,arc781,arc2017,arc840,arc174,arc352,arc171,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc992,arc565,arc732,arc926,arc847,arc149,arc39,arc91,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc382,arc1609,arc1095] (by decide +kernel)

private theorem box25_5 : Covered ⟨-67645734912, 0, 0, -318901321728, -72477573120⟩ ⟨-66571993088, 7108170874, 3554085437, -304405807104, -57982058496⟩ :=
  @joinChecked ⟨-67645734912, 0, 0, -318901321728, -72477573120⟩ ⟨-66571993088, 7108170874, 3554085437, -304405807104, -57982058496⟩ 1 3554085437 box25_3 box25_4

private theorem box25_6 : Covered ⟨-67645734912, 0, 0, -304405807104, -72477573120⟩ ⟨-66571993088, 7108170874, 3554085437, -289910292480, -57982058496⟩ :=
  Cache.leaf (-161505006) (-7491326636) [arc823,arc393,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc237,arc80,arc36,arc26,arc131,arc17,arc85,arc2,arc81,arc5,arc187,arc14,arc19,arc31,arc65,arc28,arc34,arc56,arc100,arc896,arc978,arc1332,arc352,arc171,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc16,arc620,arc1468,arc964,arc39,arc91,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc605,arc382,arc179,arc1823,arc1452,arc632] (by decide +kernel)

private theorem box25_7 : Covered ⟨-67645734912, 0, 0, -318901321728, -72477573120⟩ ⟨-66571993088, 7108170874, 3554085437, -289910292480, -57982058496⟩ :=
  @joinChecked ⟨-67645734912, 0, 0, -318901321728, -72477573120⟩ ⟨-66571993088, 7108170874, 3554085437, -289910292480, -57982058496⟩ 3 (-304405807104) box25_5 box25_6

private theorem box25_8 : Covered ⟨-67645734912, 0, 0, -318901321728, -86973087744⟩ ⟨-66571993088, 7108170874, 3554085437, -289910292480, -57982058496⟩ :=
  @joinChecked ⟨-67645734912, 0, 0, -318901321728, -86973087744⟩ ⟨-66571993088, 7108170874, 3554085437, -289910292480, -57982058496⟩ 4 (-72477573120) box25_2 box25_7

private theorem box25_9 : Covered ⟨-67645734912, 0, 3554085437, -318901321728, -86973087744⟩ ⟨-66571993088, 7108170874, 7108170874, -289910292480, -72477573120⟩ :=
  Cache.leaf (-181548771) (-7381586862) [arc823,arc393,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc237,arc80,arc36,arc26,arc35,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc19,arc31,arc65,arc28,arc34,arc56,arc100,arc896,arc1237,arc1051,arc352,arc171,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc1189,arc4661,arc7832,arc3346,arc3381,arc3382,arc3036,arc3103,arc3134,arc2647,arc2648,arc2760,arc2598,arc2782,arc5950,arc6076,arc11477,arc3849,arc822,arc809,arc39,arc91,arc29,arc13,arc25,arc41,arc312,arc40,arc32,arc58,arc605,arc382,arc1707,arc3554,arc3105,arc3555,arc4271,arc2738,arc2538,arc2296,arc2003,arc1902,arc1623,arc1562,arc1549,arc1446,arc3516,arc3420,arc3158,arc3192,arc9227,arc4569,arc2067,arc632] (by decide +kernel)

private theorem box25_10 : Covered ⟨-67645734912, 0, 3554085437, -318901321728, -72477573120⟩ ⟨-66571993088, 7108170874, 7108170874, -289910292480, -57982058496⟩ :=
  Cache.leaf (-166280996) (-7393847745) [arc823,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc237,arc80,arc36,arc26,arc437,arc17,arc85,arc2,arc81,arc5,arc187,arc14,arc19,arc31,arc65,arc28,arc34,arc56,arc100,arc896,arc566,arc3729,arc2268,arc17224,arc1787,arc1921,arc1996,arc1445,arc1550,arc1586,arc723,arc4739,arc2017,arc840,arc174,arc352,arc171,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc16,arc3673,arc565,arc732,arc1352,arc998,arc149,arc39,arc91,arc29,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc605,arc382,arc1609,arc1095] (by decide +kernel)

private theorem box25_11 : Covered ⟨-67645734912, 0, 3554085437, -318901321728, -86973087744⟩ ⟨-66571993088, 7108170874, 7108170874, -289910292480, -57982058496⟩ :=
  @joinChecked ⟨-67645734912, 0, 3554085437, -318901321728, -86973087744⟩ ⟨-66571993088, 7108170874, 7108170874, -289910292480, -57982058496⟩ 4 (-72477573120) box25_9 box25_10

private theorem box25_12 : Covered ⟨-67645734912, 0, 0, -318901321728, -86973087744⟩ ⟨-66571993088, 7108170874, 7108170874, -289910292480, -57982058496⟩ :=
  @joinChecked ⟨-67645734912, 0, 0, -318901321728, -86973087744⟩ ⟨-66571993088, 7108170874, 7108170874, -289910292480, -57982058496⟩ 2 3554085437 box25_8 box25_11

theorem part25 : Covered ⟨-67645734912, 0, 0, -318901321728, -86973087744⟩ ⟨-66571993088, 7108170874, 7108170874, -289910292480, -57982058496⟩ := box25_12

end C57a.Bloch
