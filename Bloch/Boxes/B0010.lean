module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box10_0 : Covered ⟨-68719476736, 7108170874, 0, -376883380224, -57982058496⟩ ⟨-66571993088, 14216341749, 14216341749, -362387865600, 0⟩ :=
  checkedPrune 73 (by decide +kernel)

theorem part10 : Covered ⟨-68719476736, 7108170874, 0, -376883380224, -57982058496⟩ ⟨-66571993088, 14216341749, 14216341749, -362387865600, 0⟩ := box10_0

end C57a.Bloch
