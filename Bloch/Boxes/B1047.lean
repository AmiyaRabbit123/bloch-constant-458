module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1047_0 : Covered ⟨-60129542144, 85298050498, 113730733998, -463856467968, 0⟩ ⟨-55834574848, 99514392248, 127947075747, -231928233984, 463856467968⟩ :=
  checkedPrune 69 (by decide +kernel)

theorem part1047 : Covered ⟨-60129542144, 85298050498, 113730733998, -463856467968, 0⟩ ⟨-55834574848, 99514392248, 127947075747, -231928233984, 463856467968⟩ := box1047_0

end C57a.Bloch
