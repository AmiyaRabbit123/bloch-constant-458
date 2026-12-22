module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1408_0 : Covered ⟨-34359738368, 113730733998, 199028784497, -463856467968, -463856467968⟩ ⟨-17179869184, 170596100997, 227461467997, 463856467968, 463856467968⟩ :=
  checkedPrune 0 (by decide +kernel)

theorem part1408 : Covered ⟨-34359738368, 113730733998, 199028784497, -463856467968, -463856467968⟩ ⟨-17179869184, 170596100997, 227461467997, 463856467968, 463856467968⟩ := box1408_0

end C57a.Bloch
