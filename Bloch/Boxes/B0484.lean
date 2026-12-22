module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box484_0 : Covered ⟨-68719476736, 28432683499, 14216341749, -463856467968, -463856467968⟩ ⟨-64424509440, 42649025249, 28432683499, -231928233984, -231928233984⟩ :=
  checkedPrune 58 (by decide +kernel)

theorem part484 : Covered ⟨-68719476736, 28432683499, 14216341749, -463856467968, -463856467968⟩ ⟨-64424509440, 42649025249, 28432683499, -231928233984, -231928233984⟩ := box484_0

end C57a.Bloch
