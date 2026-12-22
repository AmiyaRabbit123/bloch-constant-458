module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1020_0 : Covered ⟨-60129542144, 56865366999, 113730733998, 0, -463856467968⟩ ⟨-55834574848, 71081708748, 127947075747, 463856467968, 463856467968⟩ :=
  checkedPrune 61 (by decide +kernel)

theorem part1020 : Covered ⟨-60129542144, 56865366999, 113730733998, 0, -463856467968⟩ ⟨-55834574848, 71081708748, 127947075747, 463856467968, 463856467968⟩ := box1020_0

end C57a.Bloch
