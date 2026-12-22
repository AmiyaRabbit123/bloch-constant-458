module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box621_0 : Covered ⟨-68719476736, 42649025249, 99514392248, -463856467968, -463856467968⟩ ⟨-64424509440, 56865366999, 113730733998, 0, 0⟩ :=
  checkedPrune 66 (by decide +kernel)

theorem part621 : Covered ⟨-68719476736, 42649025249, 99514392248, -463856467968, -463856467968⟩ ⟨-64424509440, 56865366999, 113730733998, 0, 0⟩ := box621_0

end C57a.Bloch
