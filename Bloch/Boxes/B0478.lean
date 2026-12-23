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
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T032
public import Bloch.Tiles.T035
public import Bloch.Tiles.T036
public import Bloch.Tiles.T039
public import Bloch.Tiles.T040
public import Bloch.Tiles.T045
public import Bloch.Tiles.T046
public import Bloch.Tiles.T057

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 4 covered, 1 excluded, 276 arcs.
private theorem box478_0 : Covered ⟨-68719476736, 28432683499, 0, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 14216341749, 231928233984, -231928233984⟩ :=
  Cache.leaf 1122360379 2191929580 [arc10847,arc2915,arc6375,arc11533,arc11534,arc12436,arc6716,arc8167,arc1792,arc98,arc459,arc454,arc67,arc3425,arc3727,arc4069,arc12533,arc8502,arc444,arc6906,arc3110,arc6224,arc4831,arc2546,arc5858,arc3693,arc6252,arc22022,arc15507,arc15508,arc22023,arc17526,arc13672,arc10224,arc10925,arc10848,arc10225,arc2602,arc4501,arc2504,arc3565,arc1201,arc8168,arc3637,arc5583,arc2336,arc1699,arc2565,arc2949,arc5548,arc2983,arc10849,arc1894,arc4915,arc3482,arc6376,arc6706,arc11536,arc5860,arc1872,arc1710,arc8206,arc6909,arc7629,arc1058,arc10850] (by decide +kernel)

private theorem box478_1 : Covered ⟨-68719476736, 28432683499, 0, 0, -231928233984⟩ ⟨-64424509440, 42649025249, 14216341749, 231928233984, 0⟩ :=
  Cache.leaf 1122360379 2191929580 [arc13673,arc22024,arc22025,arc22026,arc22027,arc17527,arc17528,arc8946,arc11630,arc22028,arc22029,arc15509,arc22030,arc8563,arc6716,arc8167,arc1040,arc368,arc748,arc454,arc67,arc3425,arc3727,arc1130,arc1552,arc4516,arc444,arc66,arc43,arc6224,arc4831,arc3694,arc3391,arc3693,arc5344,arc889,arc476,arc2242,arc7659,arc2198,arc3083,arc4501,arc9720,arc976,arc1201,arc8168,arc3637,arc8169,arc5708,arc1699,arc3169,arc2949,arc897,arc3079,arc1514,arc740,arc1441,arc4686,arc6376,arc3698,arc6733,arc2678,arc4214,arc2794,arc4409,arc824,arc1430,arc1702] (by decide +kernel)

private theorem box478_2 : Covered ⟨-68719476736, 28432683499, 0, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 14216341749, 231928233984, 0⟩ :=
  @joinChecked ⟨-68719476736, 28432683499, 0, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 14216341749, 231928233984, 0⟩ 4 (-231928233984) box478_0 box478_1

private theorem box478_3 : Covered ⟨-68719476736, 28432683499, 0, 0, 0⟩ ⟨-64424509440, 42649025249, 14216341749, 115964116992, 463856467968⟩ :=
  Cache.leaf 1157244235 (-3155452898) [arc15510,arc13601,arc10280,arc17566,arc7870,arc15288,arc15289,arc8564,arc10997,arc5746,arc2130,arc1646,arc9722,arc805,arc106,arc101,arc362,arc151,arc138,arc117,arc176,arc216,arc2222,arc4996,arc364,arc857,arc1057,arc1436,arc1114,arc1411,arc1811,arc6377,arc6098,arc1871,arc2675,arc6251,arc5963,arc7171,arc3748,arc7422,arc13872,arc17881,arc15291,arc11640,arc13694,arc12547,arc3744,arc1602,arc2143,arc242,arc198,arc487,arc2743,arc5351,arc3392,arc2286,arc10828,arc1195,arc1592,arc1750,arc2821,arc290,arc400,arc1850,arc5724,arc3426,arc3204,arc1711,arc1935,arc8866,arc536,arc2335,arc3599,arc4408,arc1396] (by decide +kernel)

private theorem box478_4 : Covered ⟨-68719476736, 28432683499, 0, 115964116992, 0⟩ ⟨-64424509440, 42649025249, 14216341749, 231928233984, 463856467968⟩ :=
  Cache.leaf 1052479626 (-2515886811) [arc664,arc9721,arc2129,arc1646,arc9722,arc2764,arc718,arc101,arc656,arc1661,arc12444,arc15097,arc5727,arc216,arc208,arc4996,arc4037,arc1160,arc1057,arc1436,arc1114,arc1411,arc2142,arc6377,arc6098,arc10227,arc13573,arc12445,arc13574,arc8520,arc15098,arc13577,arc11564,arc1602,arc2143,arc1153,arc6724,arc487,arc2743,arc5351,arc22031,arc7626,arc10230,arc12441,arc15099,arc5249,arc2821,arc1838,arc400,arc661,arc5724,arc3426,arc3204,arc3395,arc22032,arc17882,arc15511,arc17883,arc22033,arc17884,arc10344,arc2322,arc1781,arc1596,arc878,arc4408,arc1396] (by decide +kernel)

private theorem box478_5 : Covered ⟨-68719476736, 28432683499, 0, 0, 0⟩ ⟨-64424509440, 42649025249, 14216341749, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 28432683499, 0, 0, 0⟩ ⟨-64424509440, 42649025249, 14216341749, 231928233984, 463856467968⟩ 3 115964116992 box478_3 box478_4

private theorem box478_6 : Covered ⟨-68719476736, 28432683499, 0, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 14216341749, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 28432683499, 0, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 14216341749, 231928233984, 463856467968⟩ 4 0 box478_2 box478_5

private theorem box478_7 : Covered ⟨-68719476736, 28432683499, 0, 231928233984, -463856467968⟩ ⟨-64424509440, 42649025249, 14216341749, 463856467968, 463856467968⟩ :=
  checkedPrune 52 (by decide +kernel)

private theorem box478_8 : Covered ⟨-68719476736, 28432683499, 0, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 28432683499, 0, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 14216341749, 463856467968, 463856467968⟩ 3 231928233984 box478_6 box478_7

theorem part478 : Covered ⟨-68719476736, 28432683499, 0, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 14216341749, 463856467968, 463856467968⟩ := box478_8

end C57a.Bloch
