module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1300_0 : Covered ⟨-40802189312, 213245126247, 0, 0, 115964116992⟩ ⟨-38654705664, 227461467997, 28432683499, 231928233984, 231928233984⟩ :=
  checkedPrune 32 (by decide +kernel)

theorem part1300 : Covered ⟨-40802189312, 213245126247, 0, 0, 115964116992⟩ ⟨-38654705664, 227461467997, 28432683499, 231928233984, 231928233984⟩ := box1300_0

end C57a.Bloch
