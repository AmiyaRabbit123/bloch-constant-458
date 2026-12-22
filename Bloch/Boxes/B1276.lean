module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1276_0 : Covered ⟨-51539607552, 199028784497, 0, 231928233984, 0⟩ ⟨-42949672960, 213245126247, 28432683499, 463856467968, 115964116992⟩ :=
  checkedPrune 27 (by decide +kernel)

theorem part1276 : Covered ⟨-51539607552, 199028784497, 0, 231928233984, 0⟩ ⟨-42949672960, 213245126247, 28432683499, 463856467968, 115964116992⟩ := box1276_0

end C57a.Bloch
