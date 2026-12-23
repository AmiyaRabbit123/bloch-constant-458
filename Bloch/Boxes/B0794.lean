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
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021
public import Bloch.Tiles.T023
public import Bloch.Tiles.T025
public import Bloch.Tiles.T027
public import Bloch.Tiles.T033
public import Bloch.Tiles.T037
public import Bloch.Tiles.T042
public import Bloch.Tiles.T050
public import Bloch.Tiles.T066

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 2 excluded, 155 arcs.
private theorem box794_0 : Covered ⟨-68719476736, 99514392248, 0, 0, -463856467968⟩ ⟨-64424509440, 113730733998, 14216341749, 463856467968, -231928233984⟩ :=
  checkedPrune 70 (by decide +kernel)

private theorem box794_1 : Covered ⟨-68719476736, 99514392248, 0, 0, -231928233984⟩ ⟨-64424509440, 113730733998, 14216341749, 463856467968, 0⟩ :=
  Cache.leaf 1861399387 156990483 [arc1663,arc4591,arc6953,arc2052,arc25400,arc25401,arc19533,arc25402,arc25403,arc25404,arc25405,arc25406,arc25407,arc25408,arc25409,arc25410,arc19534,arc6158,arc96,arc657,arc84,arc368,arc459,arc454,arc181,arc583,arc17,arc314,arc558,arc645,arc444,arc66,arc9875,arc6224,arc105,arc6951,arc55,arc111,arc76,arc258,arc476,arc751,arc1144,arc1353,arc8007,arc25411,arc810,arc1153,arc976,arc1201,arc1849,arc651,arc490,arc6403,arc4930,arc4024,arc2401,arc1864,arc1714,arc359,arc2195,arc6437,arc4686,arc5272,arc3698,arc10557,arc2993,arc1872,arc960,arc626,arc683,arc1058,arc1008] (by decide +kernel)

private theorem box794_2 : Covered ⟨-68719476736, 99514392248, 0, 0, -463856467968⟩ ⟨-64424509440, 113730733998, 14216341749, 463856467968, 0⟩ :=
  @joinChecked ⟨-68719476736, 99514392248, 0, 0, -463856467968⟩ ⟨-64424509440, 113730733998, 14216341749, 463856467968, 0⟩ 4 (-231928233984) box794_0 box794_1

private theorem box794_3 : Covered ⟨-68719476736, 99514392248, 0, 0, 0⟩ ⟨-64424509440, 113730733998, 14216341749, 463856467968, 231928233984⟩ :=
  Cache.leaf 1850030934 (-688016947) [arc1686,arc5968,arc14315,arc25412,arc14420,arc13047,arc10567,arc6287,arc9076,arc2764,arc96,arc101,arc656,arc368,arc748,arc454,arc185,arc583,arc208,arc770,arc1552,arc2023,arc243,arc1233,arc1114,arc1411,arc2142,arc6951,arc55,arc111,arc76,arc1183,arc476,arc737,arc1382,arc1353,arc4051,arc283,arc1128,arc1153,arc6724,arc1201,arc2743,arc5351,arc3392,arc713,arc1052,arc1218,arc1388,arc1864,arc1714,arc629,arc400,arc661,arc1675,arc8339,arc16393,arc25413,arc25414,arc25415,arc25416,arc25417,arc25418,arc25419,arc25420,arc25421,arc25422,arc19535,arc16441,arc19536,arc25423,arc25424,arc25425,arc25426,arc25427,arc16442,arc4351,arc1781,arc1596,arc824,arc5201,arc3615] (by decide +kernel)

private theorem box794_4 : Covered ⟨-68719476736, 99514392248, 0, 0, 231928233984⟩ ⟨-64424509440, 113730733998, 14216341749, 463856467968, 463856467968⟩ :=
  checkedPrune 68 (by decide +kernel)

private theorem box794_5 : Covered ⟨-68719476736, 99514392248, 0, 0, 0⟩ ⟨-64424509440, 113730733998, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 99514392248, 0, 0, 0⟩ ⟨-64424509440, 113730733998, 14216341749, 463856467968, 463856467968⟩ 4 231928233984 box794_3 box794_4

private theorem box794_6 : Covered ⟨-68719476736, 99514392248, 0, 0, -463856467968⟩ ⟨-64424509440, 113730733998, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 99514392248, 0, 0, -463856467968⟩ ⟨-64424509440, 113730733998, 14216341749, 463856467968, 463856467968⟩ 4 0 box794_2 box794_5

theorem part794 : Covered ⟨-68719476736, 99514392248, 0, 0, -463856467968⟩ ⟨-64424509440, 113730733998, 14216341749, 463856467968, 463856467968⟩ := box794_6

end C57a.Bloch
