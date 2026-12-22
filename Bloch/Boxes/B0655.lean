module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box655_0 : Covered ⟨-68719476736, 56865366999, 14216341749, -463856467968, -463856467968⟩ ⟨-64424509440, 71081708748, 28432683499, 0, -231928233984⟩ :=
  checkedPrune 59 (by decide +kernel)

theorem part655 : Covered ⟨-68719476736, 56865366999, 14216341749, -463856467968, -463856467968⟩ ⟨-64424509440, 71081708748, 28432683499, 0, -231928233984⟩ := box655_0

end C57a.Bloch
