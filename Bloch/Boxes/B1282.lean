module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1282_0 : Covered ⟨-42949672960, 199028784497, 0, 0, -231928233984⟩ ⟨-38654705664, 227461467997, 28432683499, 463856467968, -115964116992⟩ :=
  checkedPrune 28 (by decide +kernel)

theorem part1282 : Covered ⟨-42949672960, 199028784497, 0, 0, -231928233984⟩ ⟨-38654705664, 227461467997, 28432683499, 463856467968, -115964116992⟩ := box1282_0

end C57a.Bloch
