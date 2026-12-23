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
public import Bloch.Tiles.T031
public import Bloch.Tiles.T033
public import Bloch.Tiles.T037
public import Bloch.Tiles.T040
public import Bloch.Tiles.T042
public import Bloch.Tiles.T047
public import Bloch.Tiles.T049
public import Bloch.Tiles.T062

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 0 excluded, 227 arcs.
private theorem box707_0 : Covered ⟨-64424509440, 71081708748, 0, 0, -463856467968⟩ ⟨-60129542144, 85298050498, 14216341749, 231928233984, 0⟩ :=
  Cache.leaf 1512866174 1077284830 [arc5251,arc4591,arc6953,arc6226,arc1676,arc4233,arc2357,arc1499,arc84,arc368,arc459,arc454,arc67,arc35,arc3727,arc314,arc706,arc2466,arc444,arc66,arc43,arc46,arc4831,arc2546,arc5858,arc1898,arc6252,arc15674,arc23901,arc23902,arc8865,arc16133,arc16134,arc18870,arc11054,arc11134,arc11931,arc11135,arc11932,arc5871,arc4692,arc4769,arc4419,arc3868,arc3646,arc3647,arc3488,arc3400,arc3238,arc2723,arc2658,arc2604,arc7924,arc3910,arc751,arc1144,arc1353,arc2198,arc3083,arc2428,arc1153,arc976,arc1201,arc1849,arc3637,arc1297,arc2336,arc1699,arc3169,arc2949,arc897,arc4998,arc359,arc740,arc1441,arc4686,arc5272,arc3698,arc5096,arc2993,arc1872,arc1710,arc11629,arc6909,arc16135,arc1058,arc1008] (by decide +kernel)

private theorem box707_1 : Covered ⟨-64424509440, 71081708748, 0, 0, 0⟩ ⟨-60129542144, 85298050498, 14216341749, 231928233984, 463856467968⟩ :=
  Cache.leaf 1502287762 (-1776995153) [arc1686,arc9721,arc863,arc2130,arc1646,arc9368,arc2764,arc680,arc101,arc656,arc1661,arc748,arc117,arc185,arc216,arc208,arc104,arc1470,arc857,arc1057,arc1233,arc1114,arc1411,arc2142,arc86,arc6098,arc1871,arc2675,arc6251,arc476,arc737,arc1382,arc12968,arc14267,arc23903,arc11807,arc11041,arc12743,arc12761,arc16136,arc16137,arc14268,arc16138,arc15681,arc15682,arc18094,arc15683,arc15550,arc18225,arc11640,arc11007,arc3744,arc1602,arc2143,arc2879,arc6724,arc487,arc2743,arc5351,arc3392,arc8565,arc1052,arc1195,arc1592,arc1864,arc51,arc629,arc400,arc661,arc1675,arc2519,arc6282,arc3529,arc2678,arc4351,arc7170,arc4236,arc6438,arc5201,arc3615] (by decide +kernel)

private theorem box707_2 : Covered ⟨-64424509440, 71081708748, 0, 0, -463856467968⟩ ⟨-60129542144, 85298050498, 14216341749, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-64424509440, 71081708748, 0, 0, -463856467968⟩ ⟨-60129542144, 85298050498, 14216341749, 231928233984, 463856467968⟩ 4 0 box707_0 box707_1

private theorem box707_3 : Covered ⟨-64424509440, 71081708748, 0, 231928233984, -463856467968⟩ ⟨-60129542144, 85298050498, 14216341749, 463856467968, 463856467968⟩ :=
  Cache.leaf 1160111325 (-366671502) [arc9277,arc5968,arc2129,arc1646,arc9368,arc2764,arc2357,arc1499,arc84,arc368,arc748,arc454,arc5727,arc6101,arc7631,arc4284,arc6381,arc1160,arc4532,arc1233,arc1114,arc1411,arc2142,arc6951,arc3391,arc3693,arc8172,arc3695,arc4432,arc7128,arc6116,arc4520,arc1602,arc2143,arc1153,arc976,arc1201,arc1849,arc1760,arc1297,arc5708,arc7129,arc4281,arc7731,arc7372,arc3053,arc23904,arc2195,arc661,arc16139,arc2519,arc3698,arc3395,arc8664,arc333,arc3530,arc626,arc824,arc2062,arc10858] (by decide +kernel)

private theorem box707_4 : Covered ⟨-64424509440, 71081708748, 0, 0, -463856467968⟩ ⟨-60129542144, 85298050498, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-64424509440, 71081708748, 0, 0, -463856467968⟩ ⟨-60129542144, 85298050498, 14216341749, 463856467968, 463856467968⟩ 3 231928233984 box707_2 box707_3

theorem part707 : Covered ⟨-64424509440, 71081708748, 0, 0, -463856467968⟩ ⟨-60129542144, 85298050498, 14216341749, 463856467968, 463856467968⟩ := box707_4

end C57a.Bloch
