module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box914_0 : Covered ⟨-64424509440, 85298050498, 99514392248, 0, -463856467968⟩ ⟨-60129542144, 99514392248, 113730733998, 463856467968, 463856467968⟩ :=
  checkedPrune 54 (by decide +kernel)

theorem part914 : Covered ⟨-64424509440, 85298050498, 99514392248, 0, -463856467968⟩ ⟨-60129542144, 99514392248, 113730733998, 463856467968, 463856467968⟩ := box914_0

end C57a.Bloch
