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
public import Bloch.Tiles.T013
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T022
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T032
public import Bloch.Tiles.T035
public import Bloch.Tiles.T045

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 5 covered, 0 excluded, 568 arcs.
private theorem box309_0 : Covered ⟨-68719476736, 21324512624, 0, -304405807104, -115964116992⟩ ⟨-67645734912, 24878598061, 3554085437, -289910292480, -101468602368⟩ :=
  Cache.leaf (-19584531) (-7694124588) [arc202,arc393,arc47,arc254,arc419,arc23,arc8,arc52,arc11,arc237,arc80,arc319,arc67,arc35,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc65,arc28,arc82,arc56,arc90,arc1462,arc1457,arc4270,arc5333,arc1044,arc1045,arc1022,arc921,arc894,arc5332,arc3035,arc174,arc352,arc171,arc33,arc6,arc380,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc1189,arc5229,arc4136,arc2174,arc2074,arc1968,arc1563,arc1521,arc1491,arc1231,arc1209,arc1210,arc914,arc979,arc1017,arc739,arc4823,arc4751,arc4337,arc3800,arc3349,arc2909,arc2569,arc2253,arc2060,arc1969,arc1685,arc1481,arc1331,arc1175,arc1063,arc1034,arc931,arc851,arc765,arc649,arc589,arc504,arc455,arc417,arc395,arc337,arc342,arc338,arc335,arc298,arc278,arc259,arc9756,arc8543,arc1653,arc149,arc39,arc91,arc29,arc788,arc25,arc41,arc312,arc40,arc32,arc255,arc605,arc5000,arc5141,arc9685,arc10183,arc12383,arc3847,arc4676,arc4472,arc4199,arc4135,arc3894,arc3517,arc3345,arc3102,arc2738,arc2538,arc2296,arc2003,arc1902,arc1623,arc1932,arc1095] (by decide +kernel)

private theorem box309_1 : Covered ⟨-68719476736, 24878598061, 0, -304405807104, -115964116992⟩ ⟨-68182605824, 28432683499, 3554085437, -289910292480, -101468602368⟩ :=
  Cache.leaf 34944684 (-7719923961) [arc202,arc774,arc47,arc254,arc419,arc23,arc8,arc52,arc11,arc237,arc80,arc319,arc67,arc35,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc65,arc28,arc82,arc56,arc90,arc1462,arc3419,arc4323,arc6689,arc1548,arc1568,arc1475,arc1305,arc1257,arc1200,arc1044,arc1045,arc1022,arc921,arc894,arc843,arc7592,arc3474,arc840,arc174,arc352,arc171,arc33,arc6,arc380,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc1011,arc992,arc5148,arc531,arc847,arc149,arc39,arc91,arc29,arc788,arc25,arc41,arc312,arc40,arc32,arc255,arc53,arc5000,arc5141,arc3553,arc3847,arc4676,arc4579,arc4677,arc3946,arc3947,arc3796,arc13636,arc5335,arc1095] (by decide +kernel)

private theorem box309_2 : Covered ⟨-68182605824, 24878598061, 0, -304405807104, -115964116992⟩ ⟨-67645734912, 28432683499, 3554085437, -289910292480, -101468602368⟩ :=
  Cache.leaf 30857806 (-7695309117) [arc202,arc774,arc47,arc254,arc419,arc23,arc8,arc52,arc11,arc237,arc80,arc319,arc67,arc35,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc65,arc28,arc82,arc56,arc90,arc1462,arc1457,arc1001,arc3035,arc174,arc352,arc171,arc33,arc6,arc380,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc1011,arc992,arc701,arc17469,arc12398,arc2909,arc2569,arc2253,arc2060,arc1969,arc1685,arc1481,arc1331,arc1175,arc1063,arc1034,arc931,arc851,arc765,arc649,arc589,arc504,arc455,arc417,arc395,arc337,arc342,arc338,arc335,arc298,arc2815,arc1002,arc1653,arc149,arc39,arc91,arc29,arc788,arc25,arc41,arc312,arc40,arc32,arc255,arc53,arc382,arc4675,arc1823,arc1095] (by decide +kernel)

private theorem box309_3 : Covered ⟨-68719476736, 24878598061, 0, -304405807104, -115964116992⟩ ⟨-67645734912, 28432683499, 3554085437, -289910292480, -101468602368⟩ :=
  @joinChecked ⟨-68719476736, 24878598061, 0, -304405807104, -115964116992⟩ ⟨-67645734912, 28432683499, 3554085437, -289910292480, -101468602368⟩ 0 (-68182605824) box309_1 box309_2

private theorem box309_4 : Covered ⟨-68719476736, 21324512624, 0, -304405807104, -115964116992⟩ ⟨-67645734912, 28432683499, 3554085437, -289910292480, -101468602368⟩ :=
  @joinChecked ⟨-68719476736, 21324512624, 0, -304405807104, -115964116992⟩ ⟨-67645734912, 28432683499, 3554085437, -289910292480, -101468602368⟩ 1 24878598061 box309_0 box309_3

private theorem box309_5 : Covered ⟨-68719476736, 21324512624, 0, -304405807104, -101468602368⟩ ⟨-67645734912, 24878598061, 3554085437, -289910292480, -86973087744⟩ :=
  Cache.leaf 36128443 (-7708487176) [arc202,arc393,arc47,arc254,arc50,arc23,arc8,arc52,arc11,arc237,arc80,arc319,arc67,arc35,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc65,arc28,arc82,arc56,arc90,arc61,arc1457,arc1001,arc747,arc174,arc352,arc171,arc33,arc6,arc380,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc16,arc992,arc2123,arc914,arc979,arc1017,arc739,arc780,arc795,arc623,arc647,arc3349,arc2909,arc2569,arc2253,arc2060,arc1969,arc1685,arc1481,arc1331,arc1175,arc1063,arc1034,arc931,arc851,arc765,arc649,arc589,arc504,arc455,arc417,arc395,arc337,arc342,arc338,arc335,arc298,arc278,arc259,arc225,arc235,arc230,arc7142,arc4894,arc1394,arc149,arc39,arc91,arc29,arc13,arc25,arc41,arc312,arc40,arc32,arc255,arc53,arc382,arc3553,arc3847,arc4741,arc7346,arc3848,arc4754,arc4580,arc4490,arc4338,arc3102,arc2738,arc2538,arc2296,arc2003,arc1902,arc1623,arc1562,arc10178,arc3845,arc1452,arc2033] (by decide +kernel)

private theorem box309_6 : Covered ⟨-68719476736, 24878598061, 0, -304405807104, -101468602368⟩ ⟨-67645734912, 28432683499, 3554085437, -289910292480, -86973087744⟩ :=
  Cache.leaf 89749452 (-7709995003) [arc202,arc393,arc261,arc254,arc419,arc23,arc8,arc52,arc11,arc237,arc80,arc319,arc67,arc35,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc65,arc28,arc82,arc56,arc90,arc61,arc3419,arc2567,arc2497,arc2373,arc1930,arc1895,arc1822,arc1548,arc1568,arc1475,arc1305,arc1257,arc1200,arc1044,arc1045,arc1022,arc921,arc894,arc843,arc705,arc781,arc2017,arc840,arc174,arc69,arc171,arc33,arc6,arc380,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc16,arc992,arc701,arc1528,arc3383,arc2909,arc2569,arc2253,arc2060,arc1969,arc1685,arc1481,arc1331,arc1175,arc1063,arc1034,arc931,arc851,arc765,arc649,arc589,arc504,arc455,arc417,arc395,arc337,arc342,arc338,arc335,arc298,arc278,arc259,arc225,arc235,arc230,arc220,arc6107,arc3108,arc1394,arc149,arc39,arc91,arc29,arc13,arc25,arc41,arc312,arc40,arc32,arc255,arc53,arc382,arc1707,arc6238,arc7332,arc5059,arc1932,arc1095] (by decide +kernel)

private theorem box309_7 : Covered ⟨-68719476736, 21324512624, 0, -304405807104, -101468602368⟩ ⟨-67645734912, 28432683499, 3554085437, -289910292480, -86973087744⟩ :=
  @joinChecked ⟨-68719476736, 21324512624, 0, -304405807104, -101468602368⟩ ⟨-67645734912, 28432683499, 3554085437, -289910292480, -86973087744⟩ 1 24878598061 box309_5 box309_6

private theorem box309_8 : Covered ⟨-68719476736, 21324512624, 0, -304405807104, -115964116992⟩ ⟨-67645734912, 28432683499, 3554085437, -289910292480, -86973087744⟩ :=
  @joinChecked ⟨-68719476736, 21324512624, 0, -304405807104, -115964116992⟩ ⟨-67645734912, 28432683499, 3554085437, -289910292480, -86973087744⟩ 4 (-101468602368) box309_4 box309_7

theorem part309 : Covered ⟨-68719476736, 21324512624, 0, -304405807104, -115964116992⟩ ⟨-67645734912, 28432683499, 3554085437, -289910292480, -86973087744⟩ := box309_8

end C57a.Bloch
