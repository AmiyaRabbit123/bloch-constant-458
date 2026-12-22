module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1365_0 : Covered ⟨-51539607552, 113730733998, 142163417497, -463856467968, -463856467968⟩ ⟨-47244640256, 127947075747, 156379759247, 463856467968, 463856467968⟩ :=
  checkedPrune 5 (by decide +kernel)

theorem part1365 : Covered ⟨-51539607552, 113730733998, 142163417497, -463856467968, -463856467968⟩ ⟨-47244640256, 127947075747, 156379759247, 463856467968, 463856467968⟩ := box1365_0

end C57a.Bloch
