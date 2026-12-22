module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1148_0 : Covered ⟨-51539607552, 56865366999, 184812442747, -463856467968, -463856467968⟩ ⟨-42949672960, 85298050498, 199028784497, 463856467968, 463856467968⟩ :=
  checkedPrune 7 (by decide +kernel)

theorem part1148 : Covered ⟨-51539607552, 56865366999, 184812442747, -463856467968, -463856467968⟩ ⟨-42949672960, 85298050498, 199028784497, 463856467968, 463856467968⟩ := box1148_0

end C57a.Bloch
