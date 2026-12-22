module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box916_0 : Covered ⟨-64424509440, 99514392248, 85298050498, -463856467968, -463856467968⟩ ⟨-60129542144, 113730733998, 99514392248, 0, 0⟩ :=
  checkedPrune 66 (by decide +kernel)

theorem part916 : Covered ⟨-64424509440, 99514392248, 85298050498, -463856467968, -463856467968⟩ ⟨-60129542144, 113730733998, 99514392248, 0, 0⟩ := box916_0

end C57a.Bloch
