module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box331_0 : Covered ⟨-68719476736, 17770427186, 3554085437, -347892350976, -43486543872⟩ ⟨-67645734912, 21324512624, 7108170874, -333396836352, -28991029248⟩ :=
  checkedPrune 79 (by decide +kernel)

theorem part331 : Covered ⟨-68719476736, 17770427186, 3554085437, -347892350976, -43486543872⟩ ⟨-67645734912, 21324512624, 7108170874, -333396836352, -28991029248⟩ := box331_0

end C57a.Bloch
