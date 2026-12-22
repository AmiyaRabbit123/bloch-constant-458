module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box161_0 : Covered ⟨-68719476736, 0, 0, -463856467968, 115964116992⟩ ⟨-64424509440, 14216341749, 14216341749, -347892350976, 231928233984⟩ :=
  checkedPrune 51 (by decide +kernel)

theorem part161 : Covered ⟨-68719476736, 0, 0, -463856467968, 115964116992⟩ ⟨-64424509440, 14216341749, 14216341749, -347892350976, 231928233984⟩ := box161_0

end C57a.Bloch
