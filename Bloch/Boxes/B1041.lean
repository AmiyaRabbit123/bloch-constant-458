module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1041_0 : Covered ⟨-68719476736, 56865366999, 142163417497, -463856467968, -463856467968⟩ ⟨-60129542144, 85298050498, 170596100997, 463856467968, 463856467968⟩ :=
  checkedPrune 6 (by decide +kernel)

theorem part1041 : Covered ⟨-68719476736, 56865366999, 142163417497, -463856467968, -463856467968⟩ ⟨-60129542144, 85298050498, 170596100997, 463856467968, 463856467968⟩ := box1041_0

end C57a.Bloch
