module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box1_0 : Covered ⟨-68719476736, 0, 0, -463856467968, -231928233984⟩ ⟨-64424509440, 14216341749, 14216341749, -405874409472, 0⟩ :=
  checkedPrune 21 (by decide +kernel)

theorem part1 : Covered ⟨-68719476736, 0, 0, -463856467968, -231928233984⟩ ⟨-64424509440, 14216341749, 14216341749, -405874409472, 0⟩ := box1_0

end C57a.Bloch
