module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box882_0 : Covered ⟨-68719476736, 85298050498, 71081708748, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 85298050498, 463856467968, 463856467968⟩ :=
  checkedPrune 54 (by decide +kernel)

theorem part882 : Covered ⟨-68719476736, 85298050498, 71081708748, 0, -463856467968⟩ ⟨-64424509440, 99514392248, 85298050498, 463856467968, 463856467968⟩ := box882_0

end C57a.Bloch
