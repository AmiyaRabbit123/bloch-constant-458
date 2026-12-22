module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box623_0 : Covered ⟨-68719476736, 42649025249, 99514392248, -347892350976, 0⟩ ⟨-64424509440, 56865366999, 113730733998, -289910292480, 115964116992⟩ :=
  checkedPrune 65 (by decide +kernel)

theorem part623 : Covered ⟨-68719476736, 42649025249, 99514392248, -347892350976, 0⟩ ⟨-64424509440, 56865366999, 113730733998, -289910292480, 115964116992⟩ := box623_0

end C57a.Bloch
