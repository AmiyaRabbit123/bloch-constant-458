module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box878_0 : Covered ⟨-68719476736, 85298050498, 71081708748, -463856467968, 0⟩ ⟨-64424509440, 99514392248, 85298050498, -231928233984, 231928233984⟩ :=
  checkedPrune 69 (by decide +kernel)

theorem part878 : Covered ⟨-68719476736, 85298050498, 71081708748, -463856467968, 0⟩ ⟨-64424509440, 99514392248, 85298050498, -231928233984, 231928233984⟩ := box878_0

end C57a.Bloch
