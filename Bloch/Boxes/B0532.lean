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
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T033
public import Bloch.Tiles.T036
public import Bloch.Tiles.T039
public import Bloch.Tiles.T041
public import Bloch.Tiles.T046
public import Bloch.Tiles.T047
public import Bloch.Tiles.T058

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 2 excluded, 140 arcs.
private theorem box532_0 : Covered ⟨-68719476736, 42649025249, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 28432683499, 231928233984, -231928233984⟩ :=
  checkedPrune 84 (by decide +kernel)

private theorem box532_1 : Covered ⟨-68719476736, 42649025249, 14216341749, 0, -231928233984⟩ ⟨-64424509440, 56865366999, 28432683499, 231928233984, 0⟩ :=
  Cache.leaf 1313439082 961507986 [arc5251,arc11638,arc11639,arc22508,arc22509,arc22510,arc22511,arc22512,arc17944,arc8946,arc11630,arc1676,arc8563,arc6716,arc1499,arc84,arc368,arc748,arc454,arc67,arc3425,arc3727,arc1130,arc1552,arc442,arc444,arc66,arc43,arc6224,arc4831,arc18172,arc5858,arc1898,arc2795,arc889,arc476,arc2242,arc7659,arc2198,arc3083,arc4501,arc2504,arc976,arc1201,arc1849,arc3637,arc8169,arc6403,arc4930,arc1989,arc2949,arc897,arc3079,arc359,arc740,arc1441,arc4686,arc6376,arc3698,arc6733,arc2678,arc4214,arc2794,arc626,arc824,arc1058,arc1702] (by decide +kernel)

private theorem box532_2 : Covered ⟨-68719476736, 42649025249, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 28432683499, 231928233984, 0⟩ :=
  @joinChecked ⟨-68719476736, 42649025249, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 28432683499, 231928233984, 0⟩ 4 (-231928233984) box532_0 box532_1

private theorem box532_3 : Covered ⟨-68719476736, 42649025249, 14216341749, 0, 0⟩ ⟨-64424509440, 56865366999, 28432683499, 231928233984, 463856467968⟩ :=
  Cache.leaf 1192614230 (-2990994216) [arc664,arc8522,arc7870,arc863,arc2130,arc1646,arc9722,arc805,arc680,arc101,arc656,arc151,arc138,arc117,arc176,arc216,arc208,arc4996,arc364,arc857,arc1057,arc1436,arc1114,arc1411,arc2142,arc63,arc6098,arc1871,arc2675,arc10930,arc5963,arc7171,arc3748,arc15073,arc11568,arc13973,arc22513,arc12688,arc12689,arc18173,arc15744,arc12757,arc12758,arc7154,arc3744,arc1602,arc5167,arc1153,arc976,arc487,arc2743,arc5351,arc3392,arc2286,arc1052,arc1195,arc1592,arc1750,arc2821,arc290,arc400,arc1850,arc1675,arc3426,arc4292,arc3529,arc2678,arc4351,arc3859,arc2335,arc3599,arc4408,arc1396] (by decide +kernel)

private theorem box532_4 : Covered ⟨-68719476736, 42649025249, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 28432683499, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 42649025249, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 28432683499, 231928233984, 463856467968⟩ 4 0 box532_2 box532_3

private theorem box532_5 : Covered ⟨-68719476736, 42649025249, 14216341749, 231928233984, -463856467968⟩ ⟨-64424509440, 56865366999, 28432683499, 463856467968, 463856467968⟩ :=
  checkedPrune 54 (by decide +kernel)

private theorem box532_6 : Covered ⟨-68719476736, 42649025249, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 28432683499, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 42649025249, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 28432683499, 463856467968, 463856467968⟩ 3 231928233984 box532_4 box532_5

theorem part532 : Covered ⟨-68719476736, 42649025249, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 56865366999, 28432683499, 463856467968, 463856467968⟩ := box532_6

end C57a.Bloch
