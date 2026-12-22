module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1058_0 : Covered ⟨-55834574848, 85298050498, 127947075747, -463856467968, 231928233984⟩ ⟨-51539607552, 99514392248, 142163417497, 0, 463856467968⟩ :=
  checkedPrune 38 (by decide +kernel)

theorem part1058 : Covered ⟨-55834574848, 85298050498, 127947075747, -463856467968, 231928233984⟩ ⟨-51539607552, 99514392248, 142163417497, 0, 463856467968⟩ := box1058_0

end C57a.Bloch
