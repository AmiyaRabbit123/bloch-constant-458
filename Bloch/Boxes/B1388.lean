module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1388_0 : Covered ⟨-42949672960, 113730733998, 142163417497, 231928233984, -463856467968⟩ ⟨-34359738368, 142163417497, 170596100997, 463856467968, 463856467968⟩ :=
  checkedPrune 72 (by decide +kernel)

theorem part1388 : Covered ⟨-42949672960, 113730733998, 142163417497, 231928233984, -463856467968⟩ ⟨-34359738368, 142163417497, 170596100997, 463856467968, 463856467968⟩ := box1388_0

end C57a.Bloch
