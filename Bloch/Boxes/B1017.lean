module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1017_0 : Covered ⟨-68719476736, 71081708748, 127947075747, -463856467968, -463856467968⟩ ⟨-60129542144, 85298050498, 142163417497, 463856467968, 463856467968⟩ :=
  checkedPrune 6 (by decide +kernel)

theorem part1017 : Covered ⟨-68719476736, 71081708748, 127947075747, -463856467968, -463856467968⟩ ⟨-60129542144, 85298050498, 142163417497, 463856467968, 463856467968⟩ := box1017_0

end C57a.Bloch
