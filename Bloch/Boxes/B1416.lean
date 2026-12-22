module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1416_0 : Covered ⟨-34359738368, 170596100997, 170596100997, -463856467968, -463856467968⟩ ⟨0, 227461467997, 227461467997, 463856467968, 463856467968⟩ :=
  checkedPrune 0 (by decide +kernel)

theorem part1416 : Covered ⟨-34359738368, 170596100997, 170596100997, -463856467968, -463856467968⟩ ⟨0, 227461467997, 227461467997, 463856467968, 463856467968⟩ := box1416_0

end C57a.Bloch
