module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1005_0 : Covered ⟨-64424509440, 56865366999, 113730733998, -463856467968, 0⟩ ⟨-60129542144, 71081708748, 127947075747, -347892350976, 231928233984⟩ :=
  checkedPrune 35 (by decide +kernel)

theorem part1005 : Covered ⟨-64424509440, 56865366999, 113730733998, -463856467968, 0⟩ ⟨-60129542144, 71081708748, 127947075747, -347892350976, 231928233984⟩ := box1005_0

end C57a.Bloch
