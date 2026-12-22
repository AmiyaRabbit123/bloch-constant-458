module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1099_0 : Covered ⟨-51539607552, 99514392248, 142163417497, -463856467968, -463856467968⟩ ⟨-42949672960, 113730733998, 170596100997, 0, 0⟩ :=
  checkedPrune 66 (by decide +kernel)

theorem part1099 : Covered ⟨-51539607552, 99514392248, 142163417497, -463856467968, -463856467968⟩ ⟨-42949672960, 113730733998, 170596100997, 0, 0⟩ := box1099_0

end C57a.Bloch
