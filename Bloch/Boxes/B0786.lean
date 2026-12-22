module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box786_0 : Covered ⟨-68719476736, 99514392248, 0, -463856467968, -231928233984⟩ ⟨-64424509440, 113730733998, 14216341749, -231928233984, 0⟩ :=
  checkedPrune 48 (by decide +kernel)

theorem part786 : Covered ⟨-68719476736, 99514392248, 0, -463856467968, -231928233984⟩ ⟨-64424509440, 113730733998, 14216341749, -231928233984, 0⟩ := box786_0

end C57a.Bloch
