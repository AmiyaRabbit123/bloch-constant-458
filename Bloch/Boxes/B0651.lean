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
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T027
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T031
public import Bloch.Tiles.T032
public import Bloch.Tiles.T033
public import Bloch.Tiles.T035
public import Bloch.Tiles.T036
public import Bloch.Tiles.T040
public import Bloch.Tiles.T041
public import Bloch.Tiles.T046
public import Bloch.Tiles.T047
public import Bloch.Tiles.T048
public import Bloch.Tiles.T060

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 2 excluded, 235 arcs.
private theorem box651_0 : Covered ⟨-68719476736, 56865366999, 0, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 14216341749, 231928233984, -231928233984⟩ :=
  checkedPrune 84 (by decide +kernel)

private theorem box651_1 : Covered ⟨-68719476736, 56865366999, 0, 0, -231928233984⟩ ⟨-64424509440, 71081708748, 14216341749, 231928233984, 0⟩ :=
  Cache.leaf 1439156042 1353439525 [arc5251,arc4591,arc6953,arc8946,arc12739,arc18568,arc18569,arc18570,arc23413,arc10467,arc11129,arc11038,arc10381,arc11039,arc13943,arc13944,arc15676,arc15677,arc11040,arc11805,arc11806,arc12740,arc12741,arc12742,arc14117,arc14118,arc11928,arc12868,arc12869,arc14119,arc18571,arc8563,arc2357,arc1499,arc1040,arc368,arc748,arc454,arc67,arc3425,arc3727,arc1130,arc706,arc4516,arc444,arc66,arc43,arc46,arc4831,arc2546,arc5858,arc1898,arc5344,arc889,arc476,arc751,arc7659,arc2198,arc3083,arc4501,arc1153,arc976,arc1201,arc1849,arc9741,arc8169,arc6403,arc4930,arc1989,arc2401,arc897,arc4998,arc359,arc740,arc1441,arc4686,arc5272,arc3698,arc6733,arc2678,arc4214,arc2794,arc1596,arc824,arc1058,arc1702] (by decide +kernel)

private theorem box651_2 : Covered ⟨-68719476736, 56865366999, 0, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 14216341749, 231928233984, 0⟩ :=
  @joinChecked ⟨-68719476736, 56865366999, 0, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 14216341749, 231928233984, 0⟩ 4 (-231928233984) box651_0 box651_1

private theorem box651_3 : Covered ⟨-68719476736, 56865366999, 0, 0, 0⟩ ⟨-64424509440, 71081708748, 14216341749, 231928233984, 231928233984⟩ :=
  Cache.leaf 1431855982 (-2111059572) [arc7991,arc5968,arc23414,arc2052,arc1676,arc2764,arc680,arc101,arc656,arc1661,arc138,arc117,arc185,arc216,arc208,arc770,arc493,arc1160,arc360,arc1233,arc1114,arc1411,arc2142,arc6377,arc6098,arc1871,arc2675,arc6251,arc12683,arc7171,arc1885,arc4520,arc1602,arc2143,arc2879,arc6724,arc487,arc2743,arc5351,arc3392,arc2286,arc1052,arc1195,arc1592,arc1750,arc2821,arc290,arc2195,arc661,arc1675,arc2519,arc4292,arc23415,arc23416,arc23417,arc11130,arc11131,arc10402,arc11056,arc11057,arc11058,arc10403,arc10404,arc12870,arc14120,arc14121,arc14122,arc14123,arc14124,arc15971,arc15972,arc15973,arc15974,arc15511,arc17883,arc23418,arc23419,arc18572,arc17884,arc10344,arc4351,arc3859,arc2335,arc3599,arc4408,arc3615] (by decide +kernel)

private theorem box651_4 : Covered ⟨-68719476736, 56865366999, 0, 0, 231928233984⟩ ⟨-64424509440, 71081708748, 14216341749, 231928233984, 463856467968⟩ :=
  Cache.leaf 1465689368 (-2158500141) [arc6779,arc505,arc863,arc2130,arc1646,arc3172,arc805,arc106,arc101,arc1112,arc8867,arc12444,arc23420,arc176,arc969,arc2721,arc4996,arc364,arc857,arc1057,arc1233,arc1114,arc1411,arc18573,arc5966,arc6098,arc8521,arc6001,arc4679,arc12442,arc13576,arc18275,arc13872,arc7154,arc3744,arc3826,arc253,arc2879,arc6724,arc736,arc10228,arc625,arc3392,arc5348,arc10229,arc349,arc759,arc2478,arc51,arc629,arc400,arc2433,arc1675,arc2519,arc23421,arc23422,arc3696,arc1323,arc6907,arc2335,arc590,arc1637,arc2287] (by decide +kernel)

private theorem box651_5 : Covered ⟨-68719476736, 56865366999, 0, 0, 0⟩ ⟨-64424509440, 71081708748, 14216341749, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 56865366999, 0, 0, 0⟩ ⟨-64424509440, 71081708748, 14216341749, 231928233984, 463856467968⟩ 4 231928233984 box651_3 box651_4

private theorem box651_6 : Covered ⟨-68719476736, 56865366999, 0, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 14216341749, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 56865366999, 0, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 14216341749, 231928233984, 463856467968⟩ 4 0 box651_2 box651_5

private theorem box651_7 : Covered ⟨-68719476736, 56865366999, 0, 231928233984, -463856467968⟩ ⟨-64424509440, 71081708748, 14216341749, 463856467968, 463856467968⟩ :=
  checkedPrune 52 (by decide +kernel)

private theorem box651_8 : Covered ⟨-68719476736, 56865366999, 0, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 56865366999, 0, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 14216341749, 463856467968, 463856467968⟩ 3 231928233984 box651_6 box651_7

theorem part651 : Covered ⟨-68719476736, 56865366999, 0, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 14216341749, 463856467968, 463856467968⟩ := box651_8

end C57a.Bloch
