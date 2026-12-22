module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1164_0 : Covered ⟨-38654705664, 56865366999, 184812442747, -231928233984, 231928233984⟩ ⟨-34359738368, 85298050498, 199028784497, 0, 463856467968⟩ :=
  checkedPrune 38 (by decide +kernel)

theorem part1164 : Covered ⟨-38654705664, 56865366999, 184812442747, -231928233984, 231928233984⟩ ⟨-34359738368, 85298050498, 199028784497, 0, 463856467968⟩ := box1164_0

end C57a.Bloch
