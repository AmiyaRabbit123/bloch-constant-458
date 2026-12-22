module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1360_0 : Covered ⟨-51539607552, 127947075747, 113730733998, -463856467968, -463856467968⟩ ⟨-42949672960, 142163417497, 142163417497, 0, 0⟩ :=
  checkedPrune 70 (by decide +kernel)

theorem part1360 : Covered ⟨-51539607552, 127947075747, 113730733998, -463856467968, -463856467968⟩ ⟨-42949672960, 142163417497, 142163417497, 0, 0⟩ := box1360_0

end C57a.Bloch
