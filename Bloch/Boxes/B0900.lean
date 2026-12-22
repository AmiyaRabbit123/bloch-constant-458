module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box900_0 : Covered ⟨-64424509440, 85298050498, 85298050498, -463856467968, 0⟩ ⟨-60129542144, 99514392248, 99514392248, -231928233984, 231928233984⟩ :=
  checkedPrune 69 (by decide +kernel)

theorem part900 : Covered ⟨-64424509440, 85298050498, 85298050498, -463856467968, 0⟩ ⟨-60129542144, 99514392248, 99514392248, -231928233984, 231928233984⟩ := box900_0

end C57a.Bloch
