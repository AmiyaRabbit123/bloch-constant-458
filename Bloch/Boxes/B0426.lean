module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box426_0 : Covered ⟨-68719476736, 14216341749, 28432683499, -463856467968, -231928233984⟩ ⟨-64424509440, 28432683499, 42649025249, -347892350976, 0⟩ :=
  checkedPrune 57 (by decide +kernel)

theorem part426 : Covered ⟨-68719476736, 14216341749, 28432683499, -463856467968, -231928233984⟩ ⟨-64424509440, 28432683499, 42649025249, -347892350976, 0⟩ := box426_0

end C57a.Bloch
