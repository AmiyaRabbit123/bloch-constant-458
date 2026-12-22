module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1172_0 : Covered ⟨-42949672960, 85298050498, 170596100997, -231928233984, 231928233984⟩ ⟨-38654705664, 113730733998, 199028784497, 0, 463856467968⟩ :=
  checkedPrune 38 (by decide +kernel)

theorem part1172 : Covered ⟨-42949672960, 85298050498, 170596100997, -231928233984, 231928233984⟩ ⟨-38654705664, 113730733998, 199028784497, 0, 463856467968⟩ := box1172_0

end C57a.Bloch
