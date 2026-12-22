module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1137_0 : Covered ⟨-51539607552, 0, 199028784497, -463856467968, -463856467968⟩ ⟨-42949672960, 28432683499, 227461467997, 463856467968, 463856467968⟩ :=
  checkedPrune 8 (by decide +kernel)

theorem part1137 : Covered ⟨-51539607552, 0, 199028784497, -463856467968, -463856467968⟩ ⟨-42949672960, 28432683499, 227461467997, 463856467968, 463856467968⟩ := box1137_0

end C57a.Bloch
