module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box392_0 : Covered ⟨-68719476736, 14216341749, 14216341749, -463856467968, -231928233984⟩ ⟨-64424509440, 28432683499, 28432683499, -347892350976, 0⟩ :=
  checkedPrune 73 (by decide +kernel)

theorem part392 : Covered ⟨-68719476736, 14216341749, 14216341749, -463856467968, -231928233984⟩ ⟨-64424509440, 28432683499, 28432683499, -347892350976, 0⟩ := box392_0

end C57a.Bloch
