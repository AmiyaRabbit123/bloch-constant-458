module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1341_0 : Covered ⟨-42949672960, 170596100997, 85298050498, 231928233984, 0⟩ ⟨-38654705664, 199028784497, 113730733998, 463856467968, 463856467968⟩ :=
  checkedPrune 72 (by decide +kernel)

theorem part1341 : Covered ⟨-42949672960, 170596100997, 85298050498, 231928233984, 0⟩ ⟨-38654705664, 199028784497, 113730733998, 463856467968, 463856467968⟩ := box1341_0

end C57a.Bloch
