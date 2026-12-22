module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1055_0 : Covered ⟨-55834574848, 85298050498, 127947075747, -463856467968, 0⟩ ⟨-51539607552, 99514392248, 142163417497, -231928233984, 231928233984⟩ :=
  checkedPrune 69 (by decide +kernel)

theorem part1055 : Covered ⟨-55834574848, 85298050498, 127947075747, -463856467968, 0⟩ ⟨-51539607552, 99514392248, 142163417497, -231928233984, 231928233984⟩ := box1055_0

end C57a.Bloch
