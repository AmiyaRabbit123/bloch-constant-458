module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1101_0 : Covered ⟨-47244640256, 99514392248, 142163417497, -463856467968, 0⟩ ⟨-42949672960, 113730733998, 170596100997, -231928233984, 463856467968⟩ :=
  checkedPrune 69 (by decide +kernel)

theorem part1101 : Covered ⟨-47244640256, 99514392248, 142163417497, -463856467968, 0⟩ ⟨-42949672960, 113730733998, 170596100997, -231928233984, 463856467968⟩ := box1101_0

end C57a.Bloch
