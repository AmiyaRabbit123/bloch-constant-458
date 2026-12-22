module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1073_0 : Covered ⟨-51539607552, 56865366999, 156379759247, 0, -463856467968⟩ ⟨-42949672960, 71081708748, 170596100997, 463856467968, 463856467968⟩ :=
  checkedPrune 61 (by decide +kernel)

theorem part1073 : Covered ⟨-51539607552, 56865366999, 156379759247, 0, -463856467968⟩ ⟨-42949672960, 71081708748, 170596100997, 463856467968, 463856467968⟩ := box1073_0

end C57a.Bloch
