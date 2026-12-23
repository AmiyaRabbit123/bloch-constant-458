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
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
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
public import Bloch.Tiles.T039
public import Bloch.Tiles.T040
public import Bloch.Tiles.T041
public import Bloch.Tiles.T042
public import Bloch.Tiles.T049
public import Bloch.Tiles.T062

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 1 excluded, 184 arcs.
private theorem box714_0 : Covered ⟨-68719476736, 71081708748, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 85298050498, 28432683499, 231928233984, 0⟩ :=
  Cache.leaf 1629818183 403180570 [arc5251,arc4591,arc6953,arc8946,arc3209,arc1676,arc4233,arc96,arc1499,arc84,arc368,arc459,arc454,arc67,arc583,arc3727,arc314,arc706,arc442,arc444,arc66,arc43,arc6224,arc4831,arc2546,arc5858,arc1898,arc557,arc1059,arc24061,arc24062,arc16133,arc16134,arc18870,arc11054,arc11134,arc11931,arc11135,arc11932,arc12872,arc11050,arc4769,arc4419,arc3868,arc3646,arc3647,arc9362,arc1572,arc751,arc947,arc2198,arc1074,arc810,arc1153,arc976,arc1201,arc1849,arc3637,arc1297,arc1019,arc1699,arc3169,arc2949,arc897,arc4998,arc359,arc740,arc1441,arc4686,arc5272,arc3698,arc6733,arc2993,arc1872,arc9881,arc14154,arc15395,arc5734,arc683,arc1058,arc1702] (by decide +kernel)

private theorem box714_1 : Covered ⟨-68719476736, 71081708748, 14216341749, 0, 0⟩ ⟨-64424509440, 85298050498, 28432683499, 231928233984, 463856467968⟩ :=
  Cache.leaf 1616468327 (-2252078302) [arc664,arc8522,arc8270,arc863,arc5202,arc12782,arc5187,arc1646,arc3172,arc54,arc680,arc101,arc656,arc1661,arc748,arc117,arc185,arc216,arc208,arc6104,arc1470,arc857,arc1057,arc1233,arc1114,arc1411,arc2142,arc63,arc55,arc97,arc76,arc889,arc476,arc737,arc1382,arc6952,arc11807,arc11041,arc12743,arc12761,arc16136,arc16137,arc14268,arc15345,arc10942,arc11852,arc7154,arc12978,arc3826,arc5167,arc1153,arc6724,arc487,arc2743,arc625,arc3392,arc713,arc1052,arc1195,arc1592,arc1750,arc51,arc629,arc400,arc661,arc1675,arc2519,arc16114,arc19033,arc24063,arc24064,arc11179,arc11180,arc11181,arc11182,arc10517,arc11183,arc14282,arc12958,arc12959,arc12960,arc11943,arc11944,arc11945,arc11145,arc11130,arc11131,arc10402,arc11056,arc11057,arc11058,arc10403,arc10404,arc15785,arc15786,arc12744,arc10344,arc4351,arc3859,arc4151,arc2853,arc4408,arc1396] (by decide +kernel)

private theorem box714_2 : Covered ⟨-68719476736, 71081708748, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 85298050498, 28432683499, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 71081708748, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 85298050498, 28432683499, 231928233984, 463856467968⟩ 4 0 box714_0 box714_1

private theorem box714_3 : Covered ⟨-68719476736, 71081708748, 14216341749, 231928233984, -463856467968⟩ ⟨-64424509440, 85298050498, 28432683499, 463856467968, 463856467968⟩ :=
  checkedPrune 67 (by decide +kernel)

private theorem box714_4 : Covered ⟨-68719476736, 71081708748, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 85298050498, 28432683499, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 71081708748, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 85298050498, 28432683499, 463856467968, 463856467968⟩ 3 231928233984 box714_2 box714_3

theorem part714 : Covered ⟨-68719476736, 71081708748, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 85298050498, 28432683499, 463856467968, 463856467968⟩ := box714_4

end C57a.Bloch
