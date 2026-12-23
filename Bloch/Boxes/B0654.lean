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
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T031
public import Bloch.Tiles.T033
public import Bloch.Tiles.T035
public import Bloch.Tiles.T036
public import Bloch.Tiles.T040
public import Bloch.Tiles.T045
public import Bloch.Tiles.T047
public import Bloch.Tiles.T048
public import Bloch.Tiles.T061

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 0 excluded, 215 arcs.
private theorem box654_0 : Covered ⟨-64424509440, 56865366999, 0, 0, -463856467968⟩ ⟨-60129542144, 71081708748, 14216341749, 231928233984, 0⟩ :=
  Cache.leaf 1392014185 1445104046 [arc5251,arc4591,arc6953,arc6226,arc1676,arc4233,arc23468,arc1499,arc1792,arc368,arc459,arc454,arc67,arc3425,arc3727,arc1130,arc706,arc4516,arc444,arc66,arc43,arc46,arc4831,arc6951,arc3391,arc3693,arc6252,arc13671,arc17524,arc17525,arc15507,arc15508,arc23469,arc18091,arc23470,arc18586,arc8865,arc12776,arc11054,arc11134,arc11931,arc11135,arc11932,arc12872,arc11050,arc11833,arc13986,arc11043,arc3646,arc3647,arc3488,arc3400,arc3238,arc2723,arc2658,arc2604,arc2338,arc9459,arc3910,arc751,arc18587,arc23471,arc2198,arc3083,arc4501,arc1153,arc976,arc1201,arc1849,arc3637,arc1297,arc2336,arc1699,arc3169,arc2949,arc7908,arc4998,arc359,arc740,arc1441,arc4686,arc5272,arc3698,arc6733,arc2993,arc1872,arc1710,arc8206,arc6909,arc7629,arc1058,arc15490] (by decide +kernel)

private theorem box654_1 : Covered ⟨-64424509440, 56865366999, 0, 0, 0⟩ ⟨-60129542144, 71081708748, 14216341749, 231928233984, 463856467968⟩ :=
  Cache.leaf 1361806153 (-2241330266) [arc1686,arc9721,arc2506,arc1646,arc3172,arc2764,arc680,arc101,arc656,arc151,arc138,arc117,arc185,arc216,arc208,arc6104,arc1470,arc857,arc1057,arc1233,arc1114,arc1411,arc2142,arc6377,arc6098,arc1871,arc2675,arc6251,arc12683,arc7171,arc1382,arc17369,arc13872,arc7154,arc3744,arc1602,arc2143,arc1153,arc6724,arc487,arc2743,arc5351,arc3392,arc2286,arc1052,arc1195,arc1592,arc1750,arc51,arc290,arc400,arc661,arc1675,arc8992,arc4292,arc3529,arc2678,arc4351,arc7170,arc2335,arc3599,arc4408,arc1396] (by decide +kernel)

private theorem box654_2 : Covered ⟨-64424509440, 56865366999, 0, 0, -463856467968⟩ ⟨-60129542144, 71081708748, 14216341749, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-64424509440, 56865366999, 0, 0, -463856467968⟩ ⟨-60129542144, 71081708748, 14216341749, 231928233984, 463856467968⟩ 4 0 box654_0 box654_1

private theorem box654_3 : Covered ⟨-64424509440, 56865366999, 0, 231928233984, -463856467968⟩ ⟨-60129542144, 71081708748, 14216341749, 463856467968, 463856467968⟩ :=
  Cache.leaf 929409835 (-381228841) [arc9277,arc5968,arc2129,arc1646,arc9368,arc2764,arc2357,arc1499,arc84,arc368,arc748,arc156,arc5727,arc6101,arc7631,arc4284,arc6381,arc1160,arc1057,arc1233,arc1114,arc1411,arc2142,arc6951,arc3391,arc3693,arc8172,arc11553,arc4432,arc7128,arc6116,arc23472,arc1602,arc2143,arc1153,arc976,arc1201,arc1849,arc9741,arc1297,arc5708,arc7129,arc4281,arc11565,arc7372,arc3053,arc290,arc2195,arc661,arc1675,arc2519,arc3698,arc3395,arc2993,arc333,arc3530,arc626,arc824,arc2062,arc10858] (by decide +kernel)

private theorem box654_4 : Covered ⟨-64424509440, 56865366999, 0, 0, -463856467968⟩ ⟨-60129542144, 71081708748, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-64424509440, 56865366999, 0, 0, -463856467968⟩ ⟨-60129542144, 71081708748, 14216341749, 463856467968, 463856467968⟩ 3 231928233984 box654_2 box654_3

theorem part654 : Covered ⟨-64424509440, 56865366999, 0, 0, -463856467968⟩ ⟨-60129542144, 71081708748, 14216341749, 463856467968, 463856467968⟩ := box654_4

end C57a.Bloch
