module

public import Bloch.Composition

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 0 covered, 1 excluded, 0 arcs.
private theorem box264_0 : Covered ⟨-64424509440, 0, 0, -231928233984, 347892350976⟩ ⟨-60129542144, 14216341749, 14216341749, 0, 463856467968⟩ :=
  checkedPrune 16 (by decide +kernel)

theorem part264 : Covered ⟨-64424509440, 0, 0, -231928233984, 347892350976⟩ ⟨-60129542144, 14216341749, 14216341749, 0, 463856467968⟩ := box264_0

end C57a.Bloch
