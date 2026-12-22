module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1320_0 : Covered ⟨-68719476736, 170596100997, 56865366999, -463856467968, -463856467968⟩ ⟨-51539607552, 227461467997, 113730733998, 463856467968, 463856467968⟩ :=
  checkedPrune 3 (by decide +kernel)

theorem part1320 : Covered ⟨-68719476736, 170596100997, 56865366999, -463856467968, -463856467968⟩ ⟨-51539607552, 227461467997, 113730733998, 463856467968, 463856467968⟩ := box1320_0

end C57a.Bloch
