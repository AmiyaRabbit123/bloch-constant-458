module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1013_0 : Covered ⟨-64424509440, 71081708748, 113730733998, -463856467968, -463856467968⟩ ⟨-60129542144, 85298050498, 127947075747, 0, 0⟩ :=
  checkedPrune 66 (by decide +kernel)

theorem part1013 : Covered ⟨-64424509440, 71081708748, 113730733998, -463856467968, -463856467968⟩ ⟨-60129542144, 85298050498, 127947075747, 0, 0⟩ := box1013_0

end C57a.Bloch
