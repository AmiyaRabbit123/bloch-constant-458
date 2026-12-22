module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1277_0 : Covered ⟨-51539607552, 199028784497, 0, 0, 115964116992⟩ ⟨-42949672960, 213245126247, 28432683499, 463856467968, 231928233984⟩ :=
  checkedPrune 31 (by decide +kernel)

theorem part1277 : Covered ⟨-51539607552, 199028784497, 0, 0, 115964116992⟩ ⟨-42949672960, 213245126247, 28432683499, 463856467968, 231928233984⟩ := box1277_0

end C57a.Bloch
