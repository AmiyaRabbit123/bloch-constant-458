module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1373_0 : Covered ⟨-51539607552, 113730733998, 156379759247, -463856467968, -463856467968⟩ ⟨-42949672960, 142163417497, 170596100997, 463856467968, 463856467968⟩ :=
  checkedPrune 6 (by decide +kernel)

theorem part1373 : Covered ⟨-51539607552, 113730733998, 156379759247, -463856467968, -463856467968⟩ ⟨-42949672960, 142163417497, 170596100997, 463856467968, 463856467968⟩ := box1373_0

end C57a.Bloch
