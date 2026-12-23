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
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T027
public import Bloch.Tiles.T028
public import Bloch.Tiles.T029
public import Bloch.Tiles.T030
public import Bloch.Tiles.T031
public import Bloch.Tiles.T033
public import Bloch.Tiles.T036
public import Bloch.Tiles.T037
public import Bloch.Tiles.T040
public import Bloch.Tiles.T041
public import Bloch.Tiles.T048
public import Bloch.Tiles.T062

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 3 excluded, 184 arcs.
private theorem box704_0 : Covered ⟨-68719476736, 71081708748, 0, 0, -463856467968⟩ ⟨-64424509440, 85298050498, 14216341749, 231928233984, -231928233984⟩ :=
  checkedPrune 59 (by decide +kernel)

private theorem box704_1 : Covered ⟨-68719476736, 71081708748, 0, 0, -231928233984⟩ ⟨-64424509440, 85298050498, 14216341749, 231928233984, 0⟩ :=
  Cache.leaf 1615162032 1099338093 [arc5251,arc4591,arc6953,arc8946,arc12739,arc18568,arc18569,arc18570,arc9955,arc10467,arc11129,arc11038,arc10381,arc11039,arc13943,arc13944,arc15676,arc15677,arc11040,arc11805,arc11806,arc12740,arc12741,arc12742,arc14117,arc14118,arc11928,arc12868,arc12869,arc14119,arc18797,arc18798,arc18799,arc18800,arc18801,arc16110,arc14247,arc16111,arc16112,arc23818,arc18802,arc2357,arc1499,arc1040,arc368,arc459,arc454,arc67,arc583,arc3727,arc314,arc706,arc4516,arc444,arc66,arc43,arc46,arc4831,arc2546,arc5858,arc1898,arc557,arc889,arc476,arc751,arc947,arc2198,arc3083,arc2428,arc1153,arc976,arc1201,arc1849,arc9741,arc8169,arc6403,arc4930,arc1989,arc2401,arc897,arc4998,arc359,arc740,arc6437,arc4686,arc5272,arc3698,arc6733,arc2678,arc1872,arc2794,arc1596,arc824,arc1058,arc1702] (by decide +kernel)

private theorem box704_2 : Covered ⟨-68719476736, 71081708748, 0, 0, -463856467968⟩ ⟨-64424509440, 85298050498, 14216341749, 231928233984, 0⟩ :=
  @joinChecked ⟨-68719476736, 71081708748, 0, 0, -463856467968⟩ ⟨-64424509440, 85298050498, 14216341749, 231928233984, 0⟩ 4 (-231928233984) box704_0 box704_1

private theorem box704_3 : Covered ⟨-68719476736, 71081708748, 0, 0, 0⟩ ⟨-64424509440, 85298050498, 14216341749, 231928233984, 231928233984⟩ :=
  Cache.leaf 1605885437 (-1724740769) [arc1686,arc5968,arc8558,arc5976,arc2052,arc1676,arc2764,arc680,arc101,arc656,arc1661,arc748,arc117,arc185,arc216,arc208,arc770,arc493,arc2023,arc360,arc1233,arc1114,arc1411,arc2142,arc86,arc55,arc1871,arc2675,arc6251,arc476,arc737,arc1885,arc4520,arc3826,arc16113,arc2879,arc6724,arc487,arc2743,arc5351,arc3392,arc2286,arc1052,arc1195,arc1592,arc1864,arc51,arc629,arc400,arc661,arc1675,arc2519,arc16114,arc18803,arc23819,arc12958,arc12959,arc12960,arc11943,arc11944,arc11945,arc11145,arc11130,arc11131,arc10402,arc11056,arc11057,arc11058,arc10403,arc10404,arc12870,arc14120,arc14121,arc14122,arc14123,arc14124,arc15971,arc15972,arc15973,arc15974,arc23820,arc16115,arc10344,arc4351,arc7170,arc4151,arc6438,arc5201,arc3615] (by decide +kernel)

private theorem box704_4 : Covered ⟨-68719476736, 71081708748, 0, 0, 231928233984⟩ ⟨-64424509440, 85298050498, 14216341749, 231928233984, 463856467968⟩ :=
  checkedPrune 85 (by decide +kernel)

private theorem box704_5 : Covered ⟨-68719476736, 71081708748, 0, 0, 0⟩ ⟨-64424509440, 85298050498, 14216341749, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 71081708748, 0, 0, 0⟩ ⟨-64424509440, 85298050498, 14216341749, 231928233984, 463856467968⟩ 4 231928233984 box704_3 box704_4

private theorem box704_6 : Covered ⟨-68719476736, 71081708748, 0, 0, -463856467968⟩ ⟨-64424509440, 85298050498, 14216341749, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 71081708748, 0, 0, -463856467968⟩ ⟨-64424509440, 85298050498, 14216341749, 231928233984, 463856467968⟩ 4 0 box704_2 box704_5

private theorem box704_7 : Covered ⟨-68719476736, 71081708748, 0, 231928233984, -463856467968⟩ ⟨-64424509440, 85298050498, 14216341749, 463856467968, 463856467968⟩ :=
  checkedPrune 52 (by decide +kernel)

private theorem box704_8 : Covered ⟨-68719476736, 71081708748, 0, 0, -463856467968⟩ ⟨-64424509440, 85298050498, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 71081708748, 0, 0, -463856467968⟩ ⟨-64424509440, 85298050498, 14216341749, 463856467968, 463856467968⟩ 3 231928233984 box704_6 box704_7

theorem part704 : Covered ⟨-68719476736, 71081708748, 0, 0, -463856467968⟩ ⟨-64424509440, 85298050498, 14216341749, 463856467968, 463856467968⟩ := box704_8

end C57a.Bloch
