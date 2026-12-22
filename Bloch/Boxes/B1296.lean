module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1296_0 : Covered ⟨-42949672960, 199028784497, 0, 0, 115964116992⟩ ⟨-40802189312, 227461467997, 28432683499, 231928233984, 231928233984⟩ :=
  checkedPrune 32 (by decide +kernel)

theorem part1296 : Covered ⟨-42949672960, 199028784497, 0, 0, 115964116992⟩ ⟨-40802189312, 227461467997, 28432683499, 231928233984, 231928233984⟩ := box1296_0

end C57a.Bloch
