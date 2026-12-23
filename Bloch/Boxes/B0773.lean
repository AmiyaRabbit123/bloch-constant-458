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
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T033
public import Bloch.Tiles.T037
public import Bloch.Tiles.T042
public import Bloch.Tiles.T065

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 0 excluded, 214 arcs.
private theorem box773_0 : Covered ⟨-64424509440, 85298050498, 0, 0, -463856467968⟩ ⟨-60129542144, 99514392248, 14216341749, 231928233984, 0⟩ :=
  Cache.leaf 1672011935 714375175 [arc5251,arc4591,arc6953,arc2052,arc1676,arc4233,arc2357,arc1499,arc84,arc368,arc459,arc454,arc181,arc583,arc17,arc314,arc706,arc2466,arc444,arc66,arc43,arc46,arc4831,arc2546,arc5858,arc1898,arc557,arc1059,arc9018,arc11896,arc16254,arc25030,arc16133,arc16134,arc9837,arc8590,arc8591,arc7923,arc6402,arc6124,arc5871,arc4692,arc4769,arc4419,arc3868,arc3646,arc3647,arc9362,arc1572,arc751,arc1144,arc1353,arc8007,arc3083,arc2428,arc137,arc976,arc1201,arc1849,arc1760,arc1297,arc2336,arc1699,arc3169,arc2949,arc897,arc4998,arc359,arc2195,arc6437,arc4686,arc5272,arc3698,arc5096,arc2993,arc1872,arc1710,arc11629,arc6909,arc683,arc1058,arc1008] (by decide +kernel)

private theorem box773_1 : Covered ⟨-64424509440, 85298050498, 0, 0, 0⟩ ⟨-60129542144, 99514392248, 14216341749, 231928233984, 463856467968⟩ :=
  Cache.leaf 1684134715 (-1282551873) [arc1686,arc9721,arc5761,arc5746,arc2130,arc1646,arc9076,arc2764,arc680,arc101,arc656,arc1661,arc748,arc117,arc185,arc216,arc208,arc104,arc1470,arc857,arc4532,arc1233,arc1114,arc1411,arc2142,arc221,arc201,arc97,arc2675,arc889,arc476,arc737,arc1382,arc6952,arc14283,arc25031,arc14268,arc16138,arc25032,arc25033,arc12757,arc12758,arc7154,arc12978,arc3826,arc2143,arc2879,arc6724,arc487,arc2743,arc625,arc3392,arc713,arc1052,arc1195,arc1388,arc1864,arc51,arc629,arc400,arc661,arc1675,arc2519,arc6282,arc3529,arc2678,arc4351,arc1651,arc4236,arc6438,arc5201,arc3615] (by decide +kernel)

private theorem box773_2 : Covered ⟨-64424509440, 85298050498, 0, 0, -463856467968⟩ ⟨-60129542144, 99514392248, 14216341749, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-64424509440, 85298050498, 0, 0, -463856467968⟩ ⟨-60129542144, 99514392248, 14216341749, 231928233984, 463856467968⟩ 4 0 box773_0 box773_1

private theorem box773_3 : Covered ⟨-64424509440, 85298050498, 0, 231928233984, -463856467968⟩ ⟨-60129542144, 99514392248, 14216341749, 463856467968, 463856467968⟩ :=
  Cache.leaf 1415573258 (-273408463) [arc9277,arc5968,arc2129,arc1646,arc9368,arc2764,arc2357,arc1499,arc84,arc368,arc748,arc454,arc5727,arc6101,arc7631,arc770,arc6381,arc1160,arc4532,arc1233,arc1114,arc1411,arc2142,arc6951,arc9969,arc1316,arc8172,arc3695,arc4432,arc7128,arc6116,arc4520,arc6790,arc2143,arc1153,arc976,arc1201,arc1849,arc1760,arc1297,arc5708,arc7129,arc4281,arc7731,arc7372,arc3053,arc1838,arc2195,arc661,arc16139,arc2519,arc3698,arc5096,arc8664,arc333,arc3530,arc626,arc824,arc2062,arc10858] (by decide +kernel)

private theorem box773_4 : Covered ⟨-64424509440, 85298050498, 0, 0, -463856467968⟩ ⟨-60129542144, 99514392248, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-64424509440, 85298050498, 0, 0, -463856467968⟩ ⟨-60129542144, 99514392248, 14216341749, 463856467968, 463856467968⟩ 3 231928233984 box773_2 box773_3

theorem part773 : Covered ⟨-64424509440, 85298050498, 0, 0, -463856467968⟩ ⟨-60129542144, 99514392248, 14216341749, 463856467968, 463856467968⟩ := box773_4

end C57a.Bloch
