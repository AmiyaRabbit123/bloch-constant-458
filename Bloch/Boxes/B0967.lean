module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box967_0 : Covered ⟨-64424509440, 42649025249, 113730733998, -463856467968, 231928233984⟩ ⟨-60129542144, 56865366999, 127947075747, -231928233984, 463856467968⟩ :=
  checkedPrune 34 (by decide +kernel)

theorem part967 : Covered ⟨-64424509440, 42649025249, 113730733998, -463856467968, 231928233984⟩ ⟨-60129542144, 56865366999, 127947075747, -231928233984, 463856467968⟩ := box967_0

end C57a.Bloch
