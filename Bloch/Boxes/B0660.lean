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
public import Bloch.Tiles.T014
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T027
public import Bloch.Tiles.T028
public import Bloch.Tiles.T029
public import Bloch.Tiles.T030
public import Bloch.Tiles.T031
public import Bloch.Tiles.T033
public import Bloch.Tiles.T036
public import Bloch.Tiles.T040
public import Bloch.Tiles.T041
public import Bloch.Tiles.T047
public import Bloch.Tiles.T061

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 1 excluded, 179 arcs.
private theorem box660_0 : Covered ⟨-68719476736, 56865366999, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 28432683499, 231928233984, 0⟩ :=
  Cache.leaf 1487631843 719511790 [arc5251,arc11638,arc11639,arc13998,arc23556,arc8946,arc11630,arc1676,arc8563,arc96,arc1499,arc84,arc368,arc459,arc454,arc67,arc3425,arc3727,arc1130,arc706,arc442,arc444,arc66,arc43,arc6224,arc4831,arc18172,arc5858,arc1898,arc76,arc5767,arc6965,arc9424,arc23557,arc7445,arc23558,arc23559,arc23560,arc18266,arc18267,arc6111,arc12682,arc1572,arc751,arc7659,arc2198,arc3083,arc810,arc1153,arc976,arc1201,arc1849,arc3637,arc1297,arc2336,arc1699,arc3169,arc2949,arc7908,arc4998,arc359,arc740,arc1441,arc4686,arc5272,arc3698,arc6733,arc2993,arc1872,arc9881,arc14154,arc16011,arc23561,arc14151,arc10297,arc5734,arc683,arc1058,arc1702] (by decide +kernel)

private theorem box660_1 : Covered ⟨-68719476736, 56865366999, 14216341749, 0, 0⟩ ⟨-64424509440, 71081708748, 28432683499, 231928233984, 463856467968⟩ :=
  Cache.leaf 1417556629 (-2642784277) [arc664,arc8522,arc8270,arc863,arc2130,arc1646,arc3172,arc54,arc680,arc101,arc656,arc1661,arc138,arc117,arc185,arc216,arc208,arc6104,arc1470,arc857,arc1057,arc1233,arc1114,arc1411,arc2142,arc63,arc55,arc1871,arc2675,arc889,arc476,arc7171,arc1382,arc6952,arc11568,arc13973,arc15787,arc15788,arc12688,arc12689,arc10942,arc11852,arc7154,arc3744,arc1602,arc5167,arc1153,arc976,arc487,arc2743,arc5351,arc3392,arc2286,arc1052,arc1195,arc1592,arc1750,arc51,arc290,arc400,arc661,arc1675,arc2519,arc4292,arc23562,arc23563,arc23564,arc23565,arc11943,arc11944,arc11945,arc11145,arc11130,arc11131,arc10402,arc11056,arc11057,arc11058,arc10403,arc10404,arc12870,arc14120,arc14121,arc14122,arc14123,arc14124,arc15971,arc15972,arc15973,arc15974,arc15511,arc23566,arc23567,arc10344,arc4351,arc3859,arc2335,arc3599,arc4408,arc1396] (by decide +kernel)

private theorem box660_2 : Covered ⟨-68719476736, 56865366999, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 28432683499, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 56865366999, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 28432683499, 231928233984, 463856467968⟩ 4 0 box660_0 box660_1

private theorem box660_3 : Covered ⟨-68719476736, 56865366999, 14216341749, 231928233984, -463856467968⟩ ⟨-64424509440, 71081708748, 28432683499, 463856467968, 463856467968⟩ :=
  checkedPrune 54 (by decide +kernel)

private theorem box660_4 : Covered ⟨-68719476736, 56865366999, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 28432683499, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 56865366999, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 28432683499, 463856467968, 463856467968⟩ 3 231928233984 box660_2 box660_3

theorem part660 : Covered ⟨-68719476736, 56865366999, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 28432683499, 463856467968, 463856467968⟩ := box660_4

end C57a.Bloch
