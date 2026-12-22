module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1168_0 : Covered ⟨-42949672960, 85298050498, 170596100997, -463856467968, 0⟩ ⟨-38654705664, 113730733998, 199028784497, -231928233984, 463856467968⟩ :=
  checkedPrune 65 (by decide +kernel)

theorem part1168 : Covered ⟨-42949672960, 85298050498, 170596100997, -463856467968, 0⟩ ⟨-38654705664, 113730733998, 199028784497, -231928233984, 463856467968⟩ := box1168_0

end C57a.Bloch
