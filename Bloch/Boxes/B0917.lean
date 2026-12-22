module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box917_0 : Covered ⟨-64424509440, 99514392248, 85298050498, -463856467968, 0⟩ ⟨-60129542144, 113730733998, 99514392248, -231928233984, 463856467968⟩ :=
  checkedPrune 41 (by decide +kernel)

theorem part917 : Covered ⟨-64424509440, 99514392248, 85298050498, -463856467968, 0⟩ ⟨-60129542144, 113730733998, 99514392248, -231928233984, 463856467968⟩ := box917_0

end C57a.Bloch
