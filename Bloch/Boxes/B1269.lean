module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1269_0 : Covered ⟨-47244640256, 170596100997, 28432683499, 0, 231928233984⟩ ⟨-42949672960, 199028784497, 56865366999, 463856467968, 463856467968⟩ :=
  checkedPrune 68 (by decide +kernel)

theorem part1269 : Covered ⟨-47244640256, 170596100997, 28432683499, 0, 231928233984⟩ ⟨-42949672960, 199028784497, 56865366999, 463856467968, 463856467968⟩ := box1269_0

end C57a.Bloch
