module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box775_0 : Covered ⟨-68719476736, 85298050498, 14216341749, -231928233984, -463856467968⟩ ⟨-64424509440, 99514392248, 28432683499, 0, -231928233984⟩ :=
  checkedPrune 28 (by decide +kernel)

theorem part775 : Covered ⟨-68719476736, 85298050498, 14216341749, -231928233984, -463856467968⟩ ⟨-64424509440, 99514392248, 28432683499, 0, -231928233984⟩ := box775_0

end C57a.Bloch
