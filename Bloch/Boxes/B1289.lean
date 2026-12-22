module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1289_0 : Covered ⟨-38654705664, 213245126247, 0, 0, -231928233984⟩ ⟨-36507222016, 227461467997, 28432683499, 231928233984, -115964116992⟩ :=
  checkedPrune 28 (by decide +kernel)

theorem part1289 : Covered ⟨-38654705664, 213245126247, 0, 0, -231928233984⟩ ⟨-36507222016, 227461467997, 28432683499, 231928233984, -115964116992⟩ := box1289_0

end C57a.Bloch
