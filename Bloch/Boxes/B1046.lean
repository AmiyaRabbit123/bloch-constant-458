module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1046_0 : Covered ⟨-60129542144, 85298050498, 113730733998, -463856467968, -463856467968⟩ ⟨-55834574848, 99514392248, 127947075747, 0, 0⟩ :=
  checkedPrune 66 (by decide +kernel)

theorem part1046 : Covered ⟨-60129542144, 85298050498, 113730733998, -463856467968, -463856467968⟩ ⟨-55834574848, 99514392248, 127947075747, 0, 0⟩ := box1046_0

end C57a.Bloch
