module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1012_0 : Covered ⟨-68719476736, 71081708748, 113730733998, -463856467968, -463856467968⟩ ⟨-64424509440, 85298050498, 127947075747, 463856467968, 463856467968⟩ :=
  checkedPrune 5 (by decide +kernel)

theorem part1012 : Covered ⟨-68719476736, 71081708748, 113730733998, -463856467968, -463856467968⟩ ⟨-64424509440, 85298050498, 127947075747, 463856467968, 463856467968⟩ := box1012_0

end C57a.Bloch
