module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1010_0 : Covered ⟨-64424509440, 56865366999, 113730733998, 0, -463856467968⟩ ⟨-60129542144, 71081708748, 127947075747, 463856467968, 463856467968⟩ :=
  checkedPrune 54 (by decide +kernel)

theorem part1010 : Covered ⟨-64424509440, 56865366999, 113730733998, 0, -463856467968⟩ ⟨-60129542144, 71081708748, 127947075747, 463856467968, 463856467968⟩ := box1010_0

end C57a.Bloch
