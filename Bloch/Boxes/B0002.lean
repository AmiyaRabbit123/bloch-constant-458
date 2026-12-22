module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box2_0 : Covered ⟨-68719476736, 0, 0, -405874409472, -231928233984⟩ ⟨-64424509440, 14216341749, 14216341749, -376883380224, 0⟩ :=
  checkedPrune 21 (by decide +kernel)

theorem part2 : Covered ⟨-68719476736, 0, 0, -405874409472, -231928233984⟩ ⟨-64424509440, 14216341749, 14216341749, -376883380224, 0⟩ := box2_0

end C57a.Bloch
