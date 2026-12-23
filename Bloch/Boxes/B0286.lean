module

public import Bloch.Composition
public import Bloch.Tiles.T000
public import Bloch.Tiles.T001
public import Bloch.Tiles.T002
public import Bloch.Tiles.T003
public import Bloch.Tiles.T004
public import Bloch.Tiles.T005
public import Bloch.Tiles.T006
public import Bloch.Tiles.T007
public import Bloch.Tiles.T010
public import Bloch.Tiles.T011
public import Bloch.Tiles.T013
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T019
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T026
public import Bloch.Tiles.T028
public import Bloch.Tiles.T029
public import Bloch.Tiles.T030
public import Bloch.Tiles.T032
public import Bloch.Tiles.T035
public import Bloch.Tiles.T045
public import Bloch.Tiles.T055

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 2 excluded, 93 arcs.
private theorem box286_0 : Covered ⟨-68719476736, 0, 14216341749, -463856467968, 231928233984⟩ ⟨-64424509440, 14216341749, 28432683499, -231928233984, 347892350976⟩ :=
  checkedPrune 76 (by decide +kernel)

private theorem box286_1 : Covered ⟨-68719476736, 0, 14216341749, -231928233984, 231928233984⟩ ⟨-64424509440, 14216341749, 28432683499, 0, 347892350976⟩ :=
  Cache.leaf 824721970 (-6399336947) [arc4499,arc17327,arc6385,arc12431,arc10222,arc560,arc1347,arc399,arc447,arc296,arc106,arc1162,arc1112,arc158,arc88,arc291,arc650,arc969,arc453,arc908,arc364,arc2851,arc1057,arc1436,arc1601,arc1148,arc2953,arc546,arc688,arc709,arc1282,arc767,arc4994,arc2111,arc4588,arc7364,arc17393,arc17394,arc21167,arc2850,arc11511,arc21168,arc13555,arc8166,arc2176,arc253,arc242,arc189,arc736,arc1611,arc625,arc2427,arc5348,arc144,arc349,arc759,arc2166,arc51,arc320,arc2793,arc5843,arc10868,arc8532,arc7881,arc7882,arc8179,arc8180,arc7883,arc7884,arc8877,arc8878,arc13557,arc13558,arc13559,arc13560,arc11529,arc13561,arc13562,arc17395,arc12474,arc8165,arc12475,arc17396,arc5164,arc1053,arc3858,arc2381,arc1091,arc2580,arc410,arc1161,arc264,arc856] (by decide +kernel)

private theorem box286_2 : Covered ⟨-68719476736, 0, 14216341749, -463856467968, 231928233984⟩ ⟨-64424509440, 14216341749, 28432683499, 0, 347892350976⟩ :=
  @joinChecked ⟨-68719476736, 0, 14216341749, -463856467968, 231928233984⟩ ⟨-64424509440, 14216341749, 28432683499, 0, 347892350976⟩ 3 (-231928233984) box286_0 box286_1

private theorem box286_3 : Covered ⟨-68719476736, 0, 14216341749, -463856467968, 347892350976⟩ ⟨-64424509440, 14216341749, 28432683499, 0, 463856467968⟩ :=
  checkedPrune 16 (by decide +kernel)

private theorem box286_4 : Covered ⟨-68719476736, 0, 14216341749, -463856467968, 231928233984⟩ ⟨-64424509440, 14216341749, 28432683499, 0, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 0, 14216341749, -463856467968, 231928233984⟩ ⟨-64424509440, 14216341749, 28432683499, 0, 463856467968⟩ 4 347892350976 box286_2 box286_3

theorem part286 : Covered ⟨-68719476736, 0, 14216341749, -463856467968, 231928233984⟩ ⟨-64424509440, 14216341749, 28432683499, 0, 463856467968⟩ := box286_4

end C57a.Bloch
