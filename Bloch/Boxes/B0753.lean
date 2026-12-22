module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box753_0 : Covered ⟨-68719476736, 85298050498, 0, -463856467968, -463856467968⟩ ⟨-64424509440, 99514392248, 14216341749, 0, -231928233984⟩ :=
  checkedPrune 28 (by decide +kernel)

theorem part753 : Covered ⟨-68719476736, 85298050498, 0, -463856467968, -463856467968⟩ ⟨-64424509440, 99514392248, 14216341749, 0, -231928233984⟩ := box753_0

end C57a.Bloch
