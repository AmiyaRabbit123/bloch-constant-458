module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box909_0 : Covered ⟨-64424509440, 85298050498, 99514392248, -463856467968, 0⟩ ⟨-60129542144, 99514392248, 113730733998, -231928233984, 463856467968⟩ :=
  checkedPrune 69 (by decide +kernel)

theorem part909 : Covered ⟨-64424509440, 85298050498, 99514392248, -463856467968, 0⟩ ⟨-60129542144, 99514392248, 113730733998, -231928233984, 463856467968⟩ := box909_0

end C57a.Bloch
