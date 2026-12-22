module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1165_0 : Covered ⟨-42949672960, 56865366999, 184812442747, 0, -463856467968⟩ ⟨-34359738368, 85298050498, 199028784497, 463856467968, 463856467968⟩ :=
  checkedPrune 61 (by decide +kernel)

theorem part1165 : Covered ⟨-42949672960, 56865366999, 184812442747, 0, -463856467968⟩ ⟨-34359738368, 85298050498, 199028784497, 463856467968, 463856467968⟩ := box1165_0

end C57a.Bloch
