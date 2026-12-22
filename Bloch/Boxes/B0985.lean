module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box985_0 : Covered ⟨-60129542144, 42649025249, 156379759247, -463856467968, -463856467968⟩ ⟨-51539607552, 56865366999, 170596100997, 463856467968, 463856467968⟩ :=
  checkedPrune 8 (by decide +kernel)

theorem part985 : Covered ⟨-60129542144, 42649025249, 156379759247, -463856467968, -463856467968⟩ ⟨-51539607552, 56865366999, 170596100997, 463856467968, 463856467968⟩ := box985_0

end C57a.Bloch
