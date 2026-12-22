module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box940_0 : Covered ⟨-60129542144, 99514392248, 99514392248, 0, -463856467968⟩ ⟨-55834574848, 113730733998, 113730733998, 463856467968, 463856467968⟩ :=
  checkedPrune 61 (by decide +kernel)

theorem part940 : Covered ⟨-60129542144, 99514392248, 99514392248, 0, -463856467968⟩ ⟨-55834574848, 113730733998, 113730733998, 463856467968, 463856467968⟩ := box940_0

end C57a.Bloch
