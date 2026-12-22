module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1011_0 : Covered ⟨-68719476736, 56865366999, 127947075747, -463856467968, -463856467968⟩ ⟨-60129542144, 71081708748, 142163417497, 463856467968, 463856467968⟩ :=
  checkedPrune 7 (by decide +kernel)

theorem part1011 : Covered ⟨-68719476736, 56865366999, 127947075747, -463856467968, -463856467968⟩ ⟨-60129542144, 71081708748, 142163417497, 463856467968, 463856467968⟩ := box1011_0

end C57a.Bloch
