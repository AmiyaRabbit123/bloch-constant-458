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
public import Bloch.Tiles.T009
public import Bloch.Tiles.T010
public import Bloch.Tiles.T011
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
public import Bloch.Tiles.T026
public import Bloch.Tiles.T030
public import Bloch.Tiles.T032
public import Bloch.Tiles.T039
public import Bloch.Tiles.T054

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 0 excluded, 134 arcs.
private theorem box255_0 : Covered ⟨-64424509440, 0, 0, -231928233984, 0⟩ ⟨-60129542144, 14216341749, 14216341749, 0, 115964116992⟩ :=
  Cache.leaf 342651292 (-6735262431) [arc420,arc316,arc263,arc38,arc1347,arc1882,arc735,arc2319,arc2126,arc1125,arc362,arc158,arc88,arc4278,arc26,arc131,arc64,arc85,arc191,arc2466,arc360,arc1143,arc1709,arc1617,arc1811,arc5581,arc12410,arc7348,arc5958,arc100,arc197,arc405,arc222,arc6094,arc7619,arc5965,arc2912,arc7120,arc242,arc1420,arc7615,arc192,arc625,arc1247,arc713,arc1052,arc16,arc620,arc1468,arc528,arc962,arc845,arc853,arc21097,arc5846,arc4090,arc2192,arc8516,arc8163,arc5582,arc7866,arc7111,arc2059,arc2077,arc4675,arc552,arc4748,arc4486,arc3955,arc8509,arc11545] (by decide +kernel)

private theorem box255_1 : Covered ⟨-64424509440, 0, 0, -231928233984, 115964116992⟩ ⟨-60129542144, 14216341749, 14216341749, 0, 231928233984⟩ :=
  Cache.leaf 580906047 (-6379448113) [arc4829,arc155,arc1347,arc399,arc735,arc296,arc106,arc1125,arc4091,arc158,arc88,arc249,arc650,arc99,arc453,arc908,arc364,arc8871,arc1057,arc434,arc1601,arc2914,arc2403,arc5966,arc15079,arc709,arc2675,arc862,arc197,arc2111,arc4588,arc226,arc2762,arc6223,arc6225,arc5167,arc242,arc1420,arc736,arc1611,arc625,arc2427,arc5459,arc8863,arc16,arc271,arc2166,arc51,arc290,arc1738,arc5349,arc7362,arc10235,arc3638,arc1053,arc1711,arc5582,arc4587,arc2580,arc410,arc392,arc264,arc1056] (by decide +kernel)

private theorem box255_2 : Covered ⟨-64424509440, 0, 0, -231928233984, 0⟩ ⟨-60129542144, 14216341749, 14216341749, 0, 231928233984⟩ :=
  @joinChecked ⟨-64424509440, 0, 0, -231928233984, 0⟩ ⟨-60129542144, 14216341749, 14216341749, 0, 231928233984⟩ 4 115964116992 box255_0 box255_1

theorem part255 : Covered ⟨-64424509440, 0, 0, -231928233984, 0⟩ ⟨-60129542144, 14216341749, 14216341749, 0, 231928233984⟩ := box255_2

end C57a.Bloch
