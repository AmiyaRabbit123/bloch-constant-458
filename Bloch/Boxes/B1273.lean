module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1273_0 : Covered ⟨-51539607552, 199028784497, 0, 0, 0⟩ ⟨-47244640256, 213245126247, 28432683499, 231928233984, 115964116992⟩ :=
  checkedPrune 1 (by decide +kernel)

theorem part1273 : Covered ⟨-51539607552, 199028784497, 0, 0, 0⟩ ⟨-47244640256, 213245126247, 28432683499, 231928233984, 115964116992⟩ := box1273_0

end C57a.Bloch
