module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1279_0 : Covered ⟨-51539607552, 213245126247, 0, -463856467968, -463856467968⟩ ⟨-42949672960, 227461467997, 28432683499, 463856467968, 463856467968⟩ :=
  checkedPrune 1 (by decide +kernel)

theorem part1279 : Covered ⟨-51539607552, 213245126247, 0, -463856467968, -463856467968⟩ ⟨-42949672960, 227461467997, 28432683499, 463856467968, 463856467968⟩ := box1279_0

end C57a.Bloch
