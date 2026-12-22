module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1040_0 : Covered ⟨-55834574848, 71081708748, 127947075747, 0, -463856467968⟩ ⟨-51539607552, 85298050498, 142163417497, 463856467968, 463856467968⟩ :=
  checkedPrune 61 (by decide +kernel)

theorem part1040 : Covered ⟨-55834574848, 71081708748, 127947075747, 0, -463856467968⟩ ⟨-51539607552, 85298050498, 142163417497, 463856467968, 463856467968⟩ := box1040_0

end C57a.Bloch
