module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1078_0 : Covered ⟨-47244640256, 71081708748, 156379759247, 0, -463856467968⟩ ⟨-42949672960, 85298050498, 170596100997, 463856467968, 463856467968⟩ :=
  checkedPrune 61 (by decide +kernel)

theorem part1078 : Covered ⟨-47244640256, 71081708748, 156379759247, 0, -463856467968⟩ ⟨-42949672960, 85298050498, 170596100997, 463856467968, 463856467968⟩ := box1078_0

end C57a.Bloch
