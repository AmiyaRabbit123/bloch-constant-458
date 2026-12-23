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
public import Bloch.Tiles.T012
public import Bloch.Tiles.T013
public import Bloch.Tiles.T014
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
public import Bloch.Tiles.T030
public import Bloch.Tiles.T031
public import Bloch.Tiles.T033
public import Bloch.Tiles.T035
public import Bloch.Tiles.T036
public import Bloch.Tiles.T037
public import Bloch.Tiles.T040
public import Bloch.Tiles.T041
public import Bloch.Tiles.T042
public import Bloch.Tiles.T047
public import Bloch.Tiles.T048
public import Bloch.Tiles.T049
public import Bloch.Tiles.T050
public import Bloch.Tiles.T064

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 4 covered, 0 excluded, 327 arcs.
private theorem box764_0 : Covered ⟨-68719476736, 85298050498, 0, -115964116992, -231928233984⟩ ⟨-64424509440, 99514392248, 14216341749, -86973087744, -115964116992⟩ :=
  Cache.leaf 2088193840 2708599202 [arc1309,arc2915,arc716,arc1741,arc864,arc3523,arc2566,arc7700,arc329,arc368,arc154,arc246,arc67,arc35,arc17,arc20,arc1199,arc460,arc370,arc231,arc888,arc899,arc1477,arc574,arc478,arc203,arc557,arc676,arc4175,arc12971,arc16356,arc9063,arc9480,arc2063,arc2011,arc1916,arc6945,arc751,arc947,arc276,arc1092,arc293,arc646,arc186,arc445,arc673,arc331,arc356,arc2631,arc4930,arc1989,arc1068,arc897,arc4998,arc1514,arc614,arc416,arc2302,arc2021,arc2489,arc1113,arc13019,arc1872,arc1710,arc11629,arc24785,arc24786,arc24787,arc24788,arc24789,arc24790,arc24791,arc18617,arc14144,arc683,arc1058,arc1008] (by decide +kernel)

private theorem box764_1 : Covered ⟨-68719476736, 85298050498, 0, -86973087744, -231928233984⟩ ⟨-64424509440, 99514392248, 14216341749, -57982058496, -115964116992⟩ :=
  Cache.leaf 2077684782 2624356362 [arc1309,arc2915,arc6375,arc5099,arc19332,arc24792,arc24793,arc24794,arc24795,arc24796,arc18982,arc24797,arc24798,arc24799,arc24800,arc24801,arc24802,arc24803,arc24804,arc24805,arc24806,arc19088,arc19089,arc19090,arc19091,arc24807,arc24808,arc19082,arc14302,arc14303,arc16357,arc24809,arc24810,arc24811,arc24812,arc24813,arc24814,arc1040,arc98,arc154,arc246,arc6156,arc35,arc17,arc20,arc1199,arc460,arc370,arc231,arc3110,arc899,arc1477,arc574,arc478,arc203,arc557,arc676,arc4175,arc1572,arc751,arc947,arc276,arc1092,arc848,arc646,arc186,arc445,arc673,arc331,arc356,arc2631,arc4930,arc1989,arc2401,arc897,arc4998,arc1514,arc614,arc4915,arc2302,arc2021,arc2489,arc1113,arc2678,arc1872,arc24815,arc3528,arc683,arc1682,arc1008] (by decide +kernel)

private theorem box764_2 : Covered ⟨-68719476736, 85298050498, 0, -115964116992, -231928233984⟩ ⟨-64424509440, 99514392248, 14216341749, -57982058496, -115964116992⟩ :=
  @joinChecked ⟨-68719476736, 85298050498, 0, -115964116992, -231928233984⟩ ⟨-64424509440, 99514392248, 14216341749, -57982058496, -115964116992⟩ 3 (-86973087744) box764_0 box764_1

private theorem box764_3 : Covered ⟨-68719476736, 85298050498, 0, -57982058496, -231928233984⟩ ⟨-64424509440, 99514392248, 14216341749, 0, -115964116992⟩ :=
  Cache.leaf 1988327603 2081278461 [arc1309,arc4997,arc7661,arc5099,arc9458,arc14221,arc18733,arc18734,arc24816,arc24817,arc18735,arc1499,arc1040,arc98,arc154,arc454,arc6156,arc35,arc17,arc4069,arc1199,arc442,arc444,arc231,arc3110,arc5469,arc1477,arc2546,arc478,arc203,arc557,arc676,arc476,arc751,arc947,arc2198,arc2602,arc810,arc137,arc1020,arc445,arc673,arc331,arc2959,arc2631,arc4930,arc1989,arc2401,arc897,arc4998,arc1514,arc614,arc4915,arc2302,arc6376,arc2489,arc5626,arc2678,arc1872,arc2794,arc3528,arc683,arc1682,arc1008] (by decide +kernel)

private theorem box764_4 : Covered ⟨-68719476736, 85298050498, 0, -115964116992, -231928233984⟩ ⟨-64424509440, 99514392248, 14216341749, 0, -115964116992⟩ :=
  @joinChecked ⟨-68719476736, 85298050498, 0, -115964116992, -231928233984⟩ ⟨-64424509440, 99514392248, 14216341749, 0, -115964116992⟩ 3 (-57982058496) box764_2 box764_3

private theorem box764_5 : Covered ⟨-68719476736, 85298050498, 0, -115964116992, -115964116992⟩ ⟨-64424509440, 99514392248, 14216341749, 0, 0⟩ :=
  Cache.leaf 1933987987 861428862 [arc1024,arc865,arc9474,arc9469,arc9470,arc9471,arc8308,arc8670,arc8671,arc16076,arc18999,arc24818,arc24819,arc24820,arc24821,arc24822,arc24823,arc24824,arc16358,arc24825,arc24826,arc24827,arc19330,arc16355,arc16359,arc16360,arc12039,arc14368,arc16361,arc5282,arc1730,arc24828,arc12040,arc3571,arc5022,arc7961,arc1125,arc362,arc368,arc459,arc454,arc67,arc35,arc17,arc20,arc706,arc645,arc370,arc231,arc43,arc46,arc57,arc574,arc478,arc203,arc557,arc258,arc476,arc751,arc1144,arc1840,arc276,arc1437,arc293,arc137,arc198,arc445,arc268,arc619,arc1299,arc713,arc1052,arc1195,arc2401,arc1750,arc51,arc359,arc740,arc1441,arc3239,arc5085,arc2489,arc3529,arc2678,arc5613,arc6125,arc15653,arc18070,arc24829,arc24830,arc24831,arc24832,arc13756,arc6231,arc1058,arc1008] (by decide +kernel)

private theorem box764_6 : Covered ⟨-68719476736, 85298050498, 0, -115964116992, -231928233984⟩ ⟨-64424509440, 99514392248, 14216341749, 0, 0⟩ :=
  @joinChecked ⟨-68719476736, 85298050498, 0, -115964116992, -231928233984⟩ ⟨-64424509440, 99514392248, 14216341749, 0, 0⟩ 4 (-115964116992) box764_4 box764_5

theorem part764 : Covered ⟨-68719476736, 85298050498, 0, -115964116992, -231928233984⟩ ⟨-64424509440, 99514392248, 14216341749, 0, 0⟩ := box764_6

end C57a.Bloch
