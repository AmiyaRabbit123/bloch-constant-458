module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box977_0 : Covered ⟨-60129542144, 42649025249, 127947075747, 0, -463856467968⟩ ⟨-55834574848, 56865366999, 142163417497, 463856467968, 463856467968⟩ :=
  checkedPrune 54 (by decide +kernel)

theorem part977 : Covered ⟨-60129542144, 42649025249, 127947075747, 0, -463856467968⟩ ⟨-55834574848, 56865366999, 142163417497, 463856467968, 463856467968⟩ := box977_0

end C57a.Bloch
