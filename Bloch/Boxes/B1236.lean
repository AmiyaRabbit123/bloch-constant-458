module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1236_0 : Covered ⟨-68719476736, 142163417497, 56865366999, -463856467968, -463856467968⟩ ⟨-60129542144, 170596100997, 85298050498, 463856467968, 463856467968⟩ :=
  checkedPrune 3 (by decide +kernel)

theorem part1236 : Covered ⟨-68719476736, 142163417497, 56865366999, -463856467968, -463856467968⟩ ⟨-60129542144, 170596100997, 85298050498, 463856467968, 463856467968⟩ := box1236_0

end C57a.Bloch
