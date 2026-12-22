module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box906_0 : Covered ⟨-64424509440, 85298050498, 85298050498, 0, -463856467968⟩ ⟨-60129542144, 99514392248, 99514392248, 463856467968, 463856467968⟩ :=
  checkedPrune 61 (by decide +kernel)

theorem part906 : Covered ⟨-64424509440, 85298050498, 85298050498, 0, -463856467968⟩ ⟨-60129542144, 99514392248, 99514392248, 463856467968, 463856467968⟩ := box906_0

end C57a.Bloch
