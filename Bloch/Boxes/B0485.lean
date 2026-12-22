module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box485_0 : Covered ⟨-68719476736, 28432683499, 14216341749, -463856467968, -231928233984⟩ ⟨-64424509440, 42649025249, 28432683499, -347892350976, 0⟩ :=
  checkedPrune 47 (by decide +kernel)

theorem part485 : Covered ⟨-68719476736, 28432683499, 14216341749, -463856467968, -231928233984⟩ ⟨-64424509440, 42649025249, 28432683499, -347892350976, 0⟩ := box485_0

end C57a.Bloch
