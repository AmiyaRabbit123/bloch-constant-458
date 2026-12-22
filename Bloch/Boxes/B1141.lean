module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1141_0 : Covered ⟨-42949672960, 0, 213245126247, -463856467968, -463856467968⟩ ⟨-34359738368, 28432683499, 227461467997, 463856467968, 463856467968⟩ :=
  checkedPrune 9 (by decide +kernel)

theorem part1141 : Covered ⟨-42949672960, 0, 213245126247, -463856467968, -463856467968⟩ ⟨-34359738368, 28432683499, 227461467997, 463856467968, 463856467968⟩ := box1141_0

end C57a.Bloch
