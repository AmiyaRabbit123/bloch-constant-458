module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box920_0 : Covered ⟨-64424509440, 99514392248, 85298050498, -231928233984, 231928233984⟩ ⟨-60129542144, 113730733998, 99514392248, 0, 463856467968⟩ :=
  checkedPrune 38 (by decide +kernel)

theorem part920 : Covered ⟨-64424509440, 99514392248, 85298050498, -231928233984, 231928233984⟩ ⟨-60129542144, 113730733998, 99514392248, 0, 463856467968⟩ := box920_0

end C57a.Bloch
