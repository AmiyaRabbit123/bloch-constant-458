module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box866_0 : Covered ⟨-64424509440, 71081708748, 99514392248, -463856467968, 231928233984⟩ ⟨-60129542144, 85298050498, 113730733998, 0, 463856467968⟩ :=
  checkedPrune 38 (by decide +kernel)

theorem part866 : Covered ⟨-64424509440, 71081708748, 99514392248, -463856467968, 231928233984⟩ ⟨-60129542144, 85298050498, 113730733998, 0, 463856467968⟩ := box866_0

end C57a.Bloch
