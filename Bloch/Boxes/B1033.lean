module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1033_0 : Covered ⟨-60129542144, 71081708748, 113730733998, -231928233984, 231928233984⟩ ⟨-55834574848, 85298050498, 127947075747, 0, 463856467968⟩ :=
  checkedPrune 38 (by decide +kernel)

theorem part1033 : Covered ⟨-60129542144, 71081708748, 113730733998, -231928233984, 231928233984⟩ ⟨-55834574848, 85298050498, 127947075747, 0, 463856467968⟩ := box1033_0

end C57a.Bloch
