module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1253_0 : Covered ⟨-68719476736, 199028784497, 0, -463856467968, -463856467968⟩ ⟨-51539607552, 227461467997, 56865366999, 463856467968, 463856467968⟩ :=
  checkedPrune 1 (by decide +kernel)

theorem part1253 : Covered ⟨-68719476736, 199028784497, 0, -463856467968, -463856467968⟩ ⟨-51539607552, 227461467997, 56865366999, 463856467968, 463856467968⟩ := box1253_0

end C57a.Bloch
