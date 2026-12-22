module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1140_0 : Covered ⟨-42949672960, 0, 199028784497, 0, -463856467968⟩ ⟨-34359738368, 28432683499, 213245126247, 463856467968, 463856467968⟩ :=
  checkedPrune 61 (by decide +kernel)

theorem part1140 : Covered ⟨-42949672960, 0, 199028784497, 0, -463856467968⟩ ⟨-34359738368, 28432683499, 213245126247, 463856467968, 463856467968⟩ := box1140_0

end C57a.Bloch
