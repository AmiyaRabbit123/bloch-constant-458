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
public import Bloch.Tiles.T025
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 60 arcs.
private theorem box263_0 : Covered ⟨-64424509440, 0, 0, -115964116992, 231928233984⟩ ⟨-60129542144, 14216341749, 14216341749, 0, 347892350976⟩ :=
  Cache.leaf 995080873 (-5703608838) [arc2208,arc9716,arc2129,arc399,arc447,arc296,arc106,arc1162,arc1112,arc6096,arc88,arc291,arc650,arc969,arc2721,arc908,arc364,arc857,arc1057,arc1436,arc1601,arc1148,arc2953,arc546,arc688,arc709,arc1282,arc4679,arc10845,arc3048,arc4500,arc578,arc2176,arc253,arc2879,arc189,arc736,arc1611,arc11532,arc2112,arc5348,arc4283,arc349,arc759,arc2478,arc51,arc290,arc1738,arc3524,arc5724,arc3638,arc1053,arc3858,arc2381,arc1091,arc2580,arc410,arc1161,arc6097,arc856] (by decide +kernel)

theorem part263 : Covered ⟨-64424509440, 0, 0, -115964116992, 231928233984⟩ ⟨-60129542144, 14216341749, 14216341749, 0, 347892350976⟩ := box263_0

end C57a.Bloch
