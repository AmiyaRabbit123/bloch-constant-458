module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1125_0 : Covered ⟨-51539607552, 28432683499, 170596100997, 0, -463856467968⟩ ⟨-42949672960, 42649025249, 184812442747, 463856467968, 463856467968⟩ :=
  checkedPrune 61 (by decide +kernel)

theorem part1125 : Covered ⟨-51539607552, 28432683499, 170596100997, 0, -463856467968⟩ ⟨-42949672960, 42649025249, 184812442747, 463856467968, 463856467968⟩ := box1125_0

end C57a.Bloch
