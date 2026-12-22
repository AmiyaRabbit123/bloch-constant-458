module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1255_0 : Covered ⟨-51539607552, 170596100997, 0, 0, -463856467968⟩ ⟨-42949672960, 199028784497, 28432683499, 463856467968, -231928233984⟩ :=
  checkedPrune 28 (by decide +kernel)

theorem part1255 : Covered ⟨-51539607552, 170596100997, 0, 0, -463856467968⟩ ⟨-42949672960, 199028784497, 28432683499, 463856467968, -231928233984⟩ := box1255_0

end C57a.Bloch
