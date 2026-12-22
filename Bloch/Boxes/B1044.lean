module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1044_0 : Covered ⟨-60129542144, 56865366999, 156379759247, -463856467968, -463856467968⟩ ⟨-51539607552, 85298050498, 170596100997, 463856467968, 463856467968⟩ :=
  checkedPrune 7 (by decide +kernel)

theorem part1044 : Covered ⟨-60129542144, 56865366999, 156379759247, -463856467968, -463856467968⟩ ⟨-51539607552, 85298050498, 170596100997, 463856467968, 463856467968⟩ := box1044_0

end C57a.Bloch
