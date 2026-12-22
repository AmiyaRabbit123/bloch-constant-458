module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box322_0 : Covered ⟨-68719476736, 14216341749, 3554085437, -347892350976, -57982058496⟩ ⟨-67645734912, 17770427186, 7108170874, -333396836352, -43486543872⟩ :=
  checkedPrune 77 (by decide +kernel)

theorem part322 : Covered ⟨-68719476736, 14216341749, 3554085437, -347892350976, -57982058496⟩ ⟨-67645734912, 17770427186, 7108170874, -333396836352, -43486543872⟩ := box322_0

end C57a.Bloch
