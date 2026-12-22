module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1414_0 : Covered ⟨-34359738368, 199028784497, 113730733998, -463856467968, -463856467968⟩ ⟨-17179869184, 227461467997, 170596100997, 463856467968, 463856467968⟩ :=
  checkedPrune 0 (by decide +kernel)

theorem part1414 : Covered ⟨-34359738368, 199028784497, 113730733998, -463856467968, -463856467968⟩ ⟨-17179869184, 227461467997, 170596100997, 463856467968, 463856467968⟩ := box1414_0

end C57a.Bloch
