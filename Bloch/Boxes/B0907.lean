module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box907_0 : Covered ⟨-68719476736, 85298050498, 99514392248, -463856467968, -463856467968⟩ ⟨-64424509440, 99514392248, 113730733998, 463856467968, 463856467968⟩ :=
  checkedPrune 5 (by decide +kernel)

theorem part907 : Covered ⟨-68719476736, 85298050498, 99514392248, -463856467968, -463856467968⟩ ⟨-64424509440, 99514392248, 113730733998, 463856467968, 463856467968⟩ := box907_0

end C57a.Bloch
