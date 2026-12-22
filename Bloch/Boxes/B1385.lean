module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1385_0 : Covered ⟨-38654705664, 113730733998, 142163417497, -231928233984, 231928233984⟩ ⟨-34359738368, 142163417497, 170596100997, 0, 463856467968⟩ :=
  checkedPrune 38 (by decide +kernel)

theorem part1385 : Covered ⟨-38654705664, 113730733998, 142163417497, -231928233984, 231928233984⟩ ⟨-34359738368, 142163417497, 170596100997, 0, 463856467968⟩ := box1385_0

end C57a.Bloch
