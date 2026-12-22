module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box155_0 : Covered ⟨-68719476736, 0, 0, -376883380224, 0⟩ ⟨-64424509440, 14216341749, 14216341749, -362387865600, 57982058496⟩ :=
  checkedPrune 22 (by decide +kernel)

theorem part155 : Covered ⟨-68719476736, 0, 0, -376883380224, 0⟩ ⟨-64424509440, 14216341749, 14216341749, -362387865600, 57982058496⟩ := box155_0

end C57a.Bloch
