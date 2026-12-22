module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box877_0 : Covered ⟨-68719476736, 85298050498, 71081708748, -463856467968, -463856467968⟩ ⟨-64424509440, 99514392248, 85298050498, 0, 0⟩ :=
  checkedPrune 66 (by decide +kernel)

theorem part877 : Covered ⟨-68719476736, 85298050498, 71081708748, -463856467968, -463856467968⟩ ⟨-64424509440, 99514392248, 85298050498, 0, 0⟩ := box877_0

end C57a.Bloch
