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
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T019
public import Bloch.Tiles.T021
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T028
public import Bloch.Tiles.T032
public import Bloch.Tiles.T035
public import Bloch.Tiles.T039
public import Bloch.Tiles.T045
public import Bloch.Tiles.T055

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 2 excluded, 99 arcs.
private theorem box407_0 : Covered ⟨-68719476736, 14216341749, 14216341749, -463856467968, 231928233984⟩ ⟨-64424509440, 28432683499, 28432683499, -231928233984, 347892350976⟩ :=
  checkedPrune 76 (by decide +kernel)

private theorem box407_1 : Covered ⟨-68719476736, 14216341749, 14216341749, -231928233984, 231928233984⟩ ⟨-64424509440, 28432683499, 28432683499, 0, 347892350976⟩ :=
  Cache.leaf 1017199781 (-5833066138) [arc4499,arc10924,arc6385,arc2633,arc8864,arc2506,arc399,arc447,arc296,arc106,arc1162,arc1112,arc510,arc88,arc291,arc650,arc969,arc453,arc908,arc585,arc2851,arc1057,arc1436,arc1601,arc1148,arc2953,arc546,arc688,arc709,arc1282,arc767,arc2449,arc2111,arc4588,arc9772,arc12532,arc13670,arc17563,arc2036,arc2629,arc2850,arc6535,arc13555,arc8166,arc2176,arc253,arc242,arc189,arc736,arc1611,arc625,arc2112,arc563,arc144,arc349,arc759,arc3,arc51,arc290,arc1738,arc5349,arc7362,arc9266,arc17560,arc21488,arc13556,arc15081,arc15082,arc21489,arc21490,arc21491,arc21492,arc21493,arc21494,arc15086,arc15087,arc15088,arc15089,arc15090,arc15091,arc13564,arc13565,arc13566,arc13567,arc9776,arc9777,arc9783,arc12435,arc10846,arc5164,arc1053,arc3858,arc2381,arc1091,arc2580,arc410,arc1161,arc264,arc218] (by decide +kernel)

private theorem box407_2 : Covered ⟨-68719476736, 14216341749, 14216341749, -463856467968, 231928233984⟩ ⟨-64424509440, 28432683499, 28432683499, 0, 347892350976⟩ :=
  @joinChecked ⟨-68719476736, 14216341749, 14216341749, -463856467968, 231928233984⟩ ⟨-64424509440, 28432683499, 28432683499, 0, 347892350976⟩ 3 (-231928233984) box407_0 box407_1

private theorem box407_3 : Covered ⟨-68719476736, 14216341749, 14216341749, -463856467968, 347892350976⟩ ⟨-64424509440, 28432683499, 28432683499, 0, 463856467968⟩ :=
  checkedPrune 55 (by decide +kernel)

private theorem box407_4 : Covered ⟨-68719476736, 14216341749, 14216341749, -463856467968, 231928233984⟩ ⟨-64424509440, 28432683499, 28432683499, 0, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 14216341749, 14216341749, -463856467968, 231928233984⟩ ⟨-64424509440, 28432683499, 28432683499, 0, 463856467968⟩ 4 347892350976 box407_2 box407_3

theorem part407 : Covered ⟨-68719476736, 14216341749, 14216341749, -463856467968, 231928233984⟩ ⟨-64424509440, 28432683499, 28432683499, 0, 463856467968⟩ := box407_4

end C57a.Bloch
