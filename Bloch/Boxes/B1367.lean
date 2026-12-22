module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1367_0 : Covered ⟨-47244640256, 113730733998, 142163417497, -463856467968, 0⟩ ⟨-42949672960, 127947075747, 156379759247, -231928233984, 463856467968⟩ :=
  checkedPrune 69 (by decide +kernel)

theorem part1367 : Covered ⟨-47244640256, 113730733998, 142163417497, -463856467968, 0⟩ ⟨-42949672960, 127947075747, 156379759247, -231928233984, 463856467968⟩ := box1367_0

end C57a.Bloch
