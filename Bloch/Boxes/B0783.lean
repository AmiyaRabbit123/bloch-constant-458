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
public import Bloch.Tiles.T029
public import Bloch.Tiles.T030
public import Bloch.Tiles.T031
public import Bloch.Tiles.T033
public import Bloch.Tiles.T036
public import Bloch.Tiles.T037
public import Bloch.Tiles.T040
public import Bloch.Tiles.T042
public import Bloch.Tiles.T047
public import Bloch.Tiles.T050
public import Bloch.Tiles.T065

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 1 excluded, 211 arcs.
private theorem box783_0 : Covered ⟨-68719476736, 85298050498, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 28432683499, 115964116992, 0⟩ :=
  Cache.leaf 1865176291 (-4281464) [arc1663,arc4591,arc6953,arc8946,arc11630,arc1676,arc4233,arc96,arc657,arc84,arc98,arc459,arc454,arc181,arc583,arc3727,arc314,arc706,arc442,arc444,arc66,arc43,arc46,arc57,arc2546,arc5858,arc1898,arc557,arc12691,arc5015,arc8696,arc12055,arc16416,arc7923,arc6402,arc6124,arc5871,arc13924,arc7175,arc1572,arc751,arc947,arc8007,arc1074,arc810,arc137,arc1020,arc445,arc1849,arc651,arc1297,arc1019,arc2888,arc3169,arc2949,arc897,arc4998,arc359,arc2195,arc6437,arc4686,arc5272,arc3698,arc5096,arc2993,arc1872,arc960,arc15395,arc5734,arc683,arc1058,arc3709] (by decide +kernel)

private theorem box783_1 : Covered ⟨-68719476736, 85298050498, 14216341749, 0, 0⟩ ⟨-64424509440, 99514392248, 28432683499, 115964116992, 463856467968⟩ :=
  Cache.leaf 1778085907 (-2121632470) [arc1686,arc8522,arc8270,arc863,arc5202,arc12782,arc5187,arc1646,arc9368,arc54,arc96,arc101,arc656,arc1661,arc748,arc117,arc185,arc216,arc208,arc104,arc1470,arc857,arc1057,arc1233,arc1114,arc1411,arc57,arc221,arc55,arc111,arc76,arc889,arc476,arc737,arc1382,arc6952,arc14283,arc12761,arc25143,arc594,arc3826,arc253,arc242,arc198,arc487,arc2743,arc625,arc1247,arc713,arc1052,arc1195,arc1388,arc1864,arc51,arc629,arc400,arc661,arc1675,arc2519,arc11220,arc12056,arc11221,arc9390,arc12744,arc14409,arc4351,arc1781,arc626,arc2853,arc1774,arc1396] (by decide +kernel)

private theorem box783_2 : Covered ⟨-68719476736, 85298050498, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 28432683499, 115964116992, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 85298050498, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 28432683499, 115964116992, 463856467968⟩ 4 0 box783_0 box783_1

private theorem box783_3 : Covered ⟨-68719476736, 85298050498, 14216341749, 115964116992, -463856467968⟩ ⟨-64424509440, 99514392248, 28432683499, 231928233984, 463856467968⟩ :=
  Cache.leaf 1498902402 (-966636986) [arc1404,arc6734,arc25144,arc19461,arc2391,arc5024,arc8026,arc1646,arc9368,arc54,arc96,arc657,arc84,arc368,arc459,arc454,arc67,arc6101,arc1795,arc770,arc1470,arc1160,arc4532,arc1233,arc1114,arc1411,arc2142,arc63,arc55,arc111,arc76,arc889,arc476,arc1479,arc9328,arc15382,arc18242,arc1353,arc4520,arc283,arc1761,arc1153,arc976,arc1201,arc1849,arc651,arc1297,arc1019,arc7129,arc4281,arc7731,arc7372,arc3053,arc290,arc2195,arc661,arc1675,arc2519,arc3698,arc3395,arc8664,arc877,arc9881,arc19462,arc626,arc824,arc2062,arc1702] (by decide +kernel)

private theorem box783_4 : Covered ⟨-68719476736, 85298050498, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 28432683499, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 85298050498, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 28432683499, 231928233984, 463856467968⟩ 3 115964116992 box783_2 box783_3

private theorem box783_5 : Covered ⟨-68719476736, 85298050498, 14216341749, 231928233984, -463856467968⟩ ⟨-64424509440, 99514392248, 28432683499, 463856467968, 463856467968⟩ :=
  checkedPrune 67 (by decide +kernel)

private theorem box783_6 : Covered ⟨-68719476736, 85298050498, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 28432683499, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 85298050498, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 28432683499, 463856467968, 463856467968⟩ 3 231928233984 box783_4 box783_5

theorem part783 : Covered ⟨-68719476736, 85298050498, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 28432683499, 463856467968, 463856467968⟩ := box783_6

end C57a.Bloch
