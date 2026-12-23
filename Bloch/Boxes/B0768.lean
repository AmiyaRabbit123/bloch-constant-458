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
public import Bloch.Tiles.T020
public import Bloch.Tiles.T023
public import Bloch.Tiles.T025
public import Bloch.Tiles.T027
public import Bloch.Tiles.T028
public import Bloch.Tiles.T029
public import Bloch.Tiles.T030
public import Bloch.Tiles.T031
public import Bloch.Tiles.T033
public import Bloch.Tiles.T036
public import Bloch.Tiles.T037
public import Bloch.Tiles.T041
public import Bloch.Tiles.T042
public import Bloch.Tiles.T048
public import Bloch.Tiles.T049
public import Bloch.Tiles.T050
public import Bloch.Tiles.T064

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 3 excluded, 169 arcs.
private theorem box768_0 : Covered ⟨-68719476736, 85298050498, 0, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 14216341749, 231928233984, -231928233984⟩ :=
  checkedPrune 59 (by decide +kernel)

private theorem box768_1 : Covered ⟨-68719476736, 85298050498, 0, 0, -231928233984⟩ ⟨-64424509440, 99514392248, 14216341749, 231928233984, 0⟩ :=
  Cache.leaf 1770121875 847294288 [arc5251,arc4591,arc6953,arc8946,arc12739,arc8029,arc9981,arc13030,arc11040,arc11805,arc11806,arc12740,arc12741,arc12742,arc14117,arc14118,arc11928,arc12868,arc12869,arc14119,arc18797,arc18798,arc18799,arc18800,arc18801,arc16110,arc14247,arc24954,arc16392,arc18802,arc96,arc1499,arc84,arc368,arc459,arc454,arc181,arc583,arc3727,arc314,arc706,arc2466,arc444,arc66,arc43,arc46,arc4831,arc2546,arc5858,arc1898,arc557,arc889,arc476,arc751,arc947,arc8007,arc19401,arc810,arc137,arc976,arc1201,arc1849,arc9741,arc1297,arc6403,arc4930,arc4024,arc2401,arc897,arc4998,arc359,arc2195,arc6437,arc4686,arc5272,arc3698,arc10557,arc2678,arc1872,arc2794,arc626,arc683,arc1058,arc1702] (by decide +kernel)

private theorem box768_2 : Covered ⟨-68719476736, 85298050498, 0, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 14216341749, 231928233984, 0⟩ :=
  @joinChecked ⟨-68719476736, 85298050498, 0, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 14216341749, 231928233984, 0⟩ 4 (-231928233984) box768_0 box768_1

private theorem box768_3 : Covered ⟨-68719476736, 85298050498, 0, 0, 0⟩ ⟨-64424509440, 99514392248, 14216341749, 231928233984, 231928233984⟩ :=
  Cache.leaf 1766959272 (-1361080057) [arc1686,arc5968,arc14315,arc5746,arc5976,arc1646,arc1676,arc2764,arc680,arc101,arc656,arc1661,arc748,arc454,arc185,arc216,arc208,arc770,arc493,arc2023,arc360,arc1233,arc1114,arc1411,arc2142,arc221,arc55,arc97,arc76,arc1183,arc476,arc737,arc1885,arc4520,arc3826,arc16113,arc2879,arc6724,arc487,arc2743,arc5351,arc3392,arc713,arc1052,arc1195,arc1388,arc1864,arc51,arc629,arc400,arc661,arc1675,arc2519,arc16393,arc19033,arc19402,arc16394,arc10517,arc11183,arc14282,arc12958,arc12959,arc12960,arc11943,arc11944,arc11945,arc11145,arc11130,arc11131,arc10402,arc11056,arc11057,arc11058,arc10403,arc10404,arc15785,arc15786,arc12744,arc11215,arc4351,arc1651,arc1596,arc824,arc5201,arc3615] (by decide +kernel)

private theorem box768_4 : Covered ⟨-68719476736, 85298050498, 0, 0, 231928233984⟩ ⟨-64424509440, 99514392248, 14216341749, 231928233984, 463856467968⟩ :=
  checkedPrune 68 (by decide +kernel)

private theorem box768_5 : Covered ⟨-68719476736, 85298050498, 0, 0, 0⟩ ⟨-64424509440, 99514392248, 14216341749, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 85298050498, 0, 0, 0⟩ ⟨-64424509440, 99514392248, 14216341749, 231928233984, 463856467968⟩ 4 231928233984 box768_3 box768_4

private theorem box768_6 : Covered ⟨-68719476736, 85298050498, 0, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 14216341749, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 85298050498, 0, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 14216341749, 231928233984, 463856467968⟩ 4 0 box768_2 box768_5

private theorem box768_7 : Covered ⟨-68719476736, 85298050498, 0, 231928233984, -463856467968⟩ ⟨-64424509440, 99514392248, 14216341749, 463856467968, 463856467968⟩ :=
  checkedPrune 52 (by decide +kernel)

private theorem box768_8 : Covered ⟨-68719476736, 85298050498, 0, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 85298050498, 0, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 14216341749, 463856467968, 463856467968⟩ 3 231928233984 box768_6 box768_7

theorem part768 : Covered ⟨-68719476736, 85298050498, 0, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 14216341749, 463856467968, 463856467968⟩ := box768_8

end C57a.Bloch
