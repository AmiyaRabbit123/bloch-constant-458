module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1045_0 : Covered ⟨-68719476736, 85298050498, 113730733998, -463856467968, -463856467968⟩ ⟨-60129542144, 113730733998, 142163417497, 463856467968, 463856467968⟩ :=
  checkedPrune 6 (by decide +kernel)

theorem part1045 : Covered ⟨-68719476736, 85298050498, 113730733998, -463856467968, -463856467968⟩ ⟨-60129542144, 113730733998, 142163417497, 463856467968, 463856467968⟩ := box1045_0

end C57a.Bloch
