module

public import Bloch.Composition
public import Bloch.Tiles.T000
public import Bloch.Tiles.T001
public import Bloch.Tiles.T002
public import Bloch.Tiles.T004
public import Bloch.Tiles.T006
public import Bloch.Tiles.T007
public import Bloch.Tiles.T008
public import Bloch.Tiles.T009
public import Bloch.Tiles.T010
public import Bloch.Tiles.T011
public import Bloch.Tiles.T012
public import Bloch.Tiles.T013
public import Bloch.Tiles.T015
public import Bloch.Tiles.T028

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 2 excluded, 77 arcs.
private theorem box829_0 : Covered ⟨-68719476736, 56865366999, 85298050498, -115964116992, 0⟩ ⟨-66571993088, 71081708748, 99514392248, -57982058496, 231928233984⟩ :=
  checkedPrune 61 (by decide +kernel)

private theorem box829_1 : Covered ⟨-66571993088, 56865366999, 85298050498, -115964116992, 0⟩ ⟨-64424509440, 71081708748, 99514392248, -57982058496, 231928233984⟩ :=
  Cache.leaf 1003251154 (-4461048765) [arc611,arc155,arc482,arc1690,arc224,arc113,arc54,arc96,arc213,arc84,arc368,arc138,arc117,arc185,arc216,arc208,arc104,arc493,arc811,arc360,arc66,arc43,arc46,arc262,arc63,arc55,arc111,arc76,arc248,arc61,arc30,arc114,arc3272,arc37,arc122,arc242,arc121,arc120,arc268,arc1087,arc813,arc12,arc83,arc45,arc1,arc3,arc51,arc290,arc853,arc2854,arc6006,arc2683,arc3013,arc3014,arc2956,arc3642,arc4290,arc3643,arc4159,arc4689,arc4160,arc4353,arc5264,arc4291,arc11127,arc787,arc604,arc214,arc1053,arc150,arc1121,arc140,arc833,arc884,arc933,arc548,arc567] (by decide +kernel)

private theorem box829_2 : Covered ⟨-68719476736, 56865366999, 85298050498, -115964116992, 0⟩ ⟨-64424509440, 71081708748, 99514392248, -57982058496, 231928233984⟩ :=
  @joinChecked ⟨-68719476736, 56865366999, 85298050498, -115964116992, 0⟩ ⟨-64424509440, 71081708748, 99514392248, -57982058496, 231928233984⟩ 0 (-66571993088) box829_0 box829_1

private theorem box829_3 : Covered ⟨-68719476736, 56865366999, 85298050498, -57982058496, 0⟩ ⟨-64424509440, 71081708748, 99514392248, 0, 231928233984⟩ :=
  checkedPrune 61 (by decide +kernel)

private theorem box829_4 : Covered ⟨-68719476736, 56865366999, 85298050498, -115964116992, 0⟩ ⟨-64424509440, 71081708748, 99514392248, 0, 231928233984⟩ :=
  @joinChecked ⟨-68719476736, 56865366999, 85298050498, -115964116992, 0⟩ ⟨-64424509440, 71081708748, 99514392248, 0, 231928233984⟩ 3 (-57982058496) box829_2 box829_3

theorem part829 : Covered ⟨-68719476736, 56865366999, 85298050498, -115964116992, 0⟩ ⟨-64424509440, 71081708748, 99514392248, 0, 231928233984⟩ := box829_4

end C57a.Bloch
