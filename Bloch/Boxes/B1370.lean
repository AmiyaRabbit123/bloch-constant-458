module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1370_0 : Covered ⟨-47244640256, 113730733998, 142163417497, -231928233984, 231928233984⟩ ⟨-42949672960, 127947075747, 156379759247, 0, 463856467968⟩ :=
  checkedPrune 38 (by decide +kernel)

theorem part1370 : Covered ⟨-47244640256, 113730733998, 142163417497, -231928233984, 231928233984⟩ ⟨-42949672960, 127947075747, 156379759247, 0, 463856467968⟩ := box1370_0

end C57a.Bloch
