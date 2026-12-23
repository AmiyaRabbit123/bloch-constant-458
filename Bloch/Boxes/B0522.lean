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
public import Bloch.Tiles.T030
public import Bloch.Tiles.T032
public import Bloch.Tiles.T033
public import Bloch.Tiles.T035
public import Bloch.Tiles.T036
public import Bloch.Tiles.T039
public import Bloch.Tiles.T040
public import Bloch.Tiles.T045
public import Bloch.Tiles.T046
public import Bloch.Tiles.T047
public import Bloch.Tiles.T058

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 2 excluded, 235 arcs.
private theorem box522_0 : Covered ⟨-68719476736, 42649025249, 0, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 14216341749, 231928233984, -231928233984⟩ :=
  Cache.leaf 1476654713 2615421995 [arc10847,arc2915,arc6375,arc22339,arc11534,arc12436,arc6716,arc8167,arc1792,arc98,arc459,arc454,arc67,arc3425,arc3727,arc4069,arc12533,arc8502,arc444,arc6906,arc3110,arc6224,arc4831,arc2546,arc5858,arc1898,arc6252,arc15674,arc18091,arc22340,arc22341,arc22342,arc22343,arc22344,arc13672,arc10224,arc10925,arc10848,arc10225,arc2602,arc4501,arc2504,arc3565,arc1201,arc1849,arc3637,arc5583,arc2336,arc1699,arc3169,arc2949,arc5548,arc2983,arc10849,arc10856,arc4915,arc4686,arc6376,arc22345,arc11536,arc5860,arc1872,arc1710,arc11629,arc15675,arc683,arc1058,arc10850] (by decide +kernel)

private theorem box522_1 : Covered ⟨-68719476736, 42649025249, 0, 0, -231928233984⟩ ⟨-64424509440, 56865366999, 14216341749, 231928233984, 0⟩ :=
  Cache.leaf 1286429634 1651927165 [arc5251,arc11638,arc11639,arc22346,arc17565,arc8946,arc12739,arc22347,arc22348,arc22349,arc11038,arc10381,arc11039,arc13943,arc13944,arc15676,arc15677,arc11040,arc11805,arc11806,arc12740,arc12741,arc12742,arc22350,arc22351,arc8563,arc6716,arc1499,arc1040,arc368,arc748,arc454,arc67,arc3425,arc3727,arc1130,arc706,arc442,arc444,arc66,arc43,arc6224,arc4831,arc6951,arc3391,arc3693,arc5344,arc889,arc476,arc2242,arc7659,arc2198,arc3083,arc4501,arc9720,arc976,arc1201,arc1849,arc3637,arc8169,arc5708,arc1699,arc3169,arc2949,arc897,arc4998,arc359,arc740,arc1441,arc4686,arc6376,arc3698,arc6733,arc2678,arc4214,arc2794,arc2652,arc824,arc1058,arc1702] (by decide +kernel)

private theorem box522_2 : Covered ⟨-68719476736, 42649025249, 0, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 14216341749, 231928233984, 0⟩ :=
  @joinChecked ⟨-68719476736, 42649025249, 0, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 14216341749, 231928233984, 0⟩ 4 (-231928233984) box522_0 box522_1

private theorem box522_3 : Covered ⟨-68719476736, 42649025249, 0, 231928233984, -463856467968⟩ ⟨-64424509440, 56865366999, 14216341749, 463856467968, 0⟩ :=
  checkedPrune 52 (by decide +kernel)

private theorem box522_4 : Covered ⟨-68719476736, 42649025249, 0, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 14216341749, 463856467968, 0⟩ :=
  @joinChecked ⟨-68719476736, 42649025249, 0, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 14216341749, 463856467968, 0⟩ 3 231928233984 box522_2 box522_3

private theorem box522_5 : Covered ⟨-68719476736, 42649025249, 0, 0, 0⟩ ⟨-64424509440, 56865366999, 14216341749, 231928233984, 463856467968⟩ :=
  Cache.leaf 1257087887 (-2499778532) [arc2022,arc8522,arc13692,arc17567,arc15288,arc15289,arc8564,arc7909,arc15290,arc5746,arc2130,arc1646,arc9722,arc2764,arc680,arc101,arc656,arc151,arc138,arc117,arc176,arc216,arc208,arc4996,arc364,arc857,arc1057,arc1436,arc1114,arc1411,arc2142,arc6377,arc6098,arc1871,arc2675,arc6251,arc12683,arc7171,arc3748,arc6952,arc11807,arc11041,arc12743,arc18092,arc15678,arc15679,arc15680,arc18093,arc15681,arc15682,arc18094,arc15683,arc17881,arc15291,arc11640,arc11007,arc3744,arc1602,arc2143,arc1153,arc6724,arc487,arc2743,arc5351,arc3392,arc2286,arc1052,arc1195,arc1592,arc1750,arc2821,arc290,arc400,arc661,arc1675,arc3426,arc4292,arc18095,arc9390,arc12744,arc10344,arc4351,arc3859,arc2335,arc3599,arc4408,arc1396] (by decide +kernel)

private theorem box522_6 : Covered ⟨-68719476736, 42649025249, 0, 231928233984, 0⟩ ⟨-64424509440, 56865366999, 14216341749, 463856467968, 463856467968⟩ :=
  checkedPrune 52 (by decide +kernel)

private theorem box522_7 : Covered ⟨-68719476736, 42649025249, 0, 0, 0⟩ ⟨-64424509440, 56865366999, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 42649025249, 0, 0, 0⟩ ⟨-64424509440, 56865366999, 14216341749, 463856467968, 463856467968⟩ 3 231928233984 box522_5 box522_6

private theorem box522_8 : Covered ⟨-68719476736, 42649025249, 0, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 42649025249, 0, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 14216341749, 463856467968, 463856467968⟩ 4 0 box522_4 box522_7

theorem part522 : Covered ⟨-68719476736, 42649025249, 0, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 14216341749, 463856467968, 463856467968⟩ := box522_8

end C57a.Bloch
