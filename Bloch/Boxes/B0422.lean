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
public import Bloch.Tiles.T008
public import Bloch.Tiles.T009
public import Bloch.Tiles.T010
public import Bloch.Tiles.T011
public import Bloch.Tiles.T012
public import Bloch.Tiles.T013
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T020
public import Bloch.Tiles.T022
public import Bloch.Tiles.T024
public import Bloch.Tiles.T026
public import Bloch.Tiles.T030
public import Bloch.Tiles.T032
public import Bloch.Tiles.T045
public import Bloch.Tiles.T056

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 2 excluded, 102 arcs.
private theorem box422_0 : Covered ⟨-68719476736, 0, 28432683499, -463856467968, 231928233984⟩ ⟨-64424509440, 14216341749, 42649025249, -231928233984, 347892350976⟩ :=
  checkedPrune 76 (by decide +kernel)

private theorem box422_1 : Covered ⟨-68719476736, 0, 28432683499, -231928233984, 231928233984⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 347892350976⟩ :=
  Cache.leaf 707208210 (-6205218377) [arc4499,arc2100,arc307,arc560,arc1347,arc399,arc447,arc296,arc106,arc101,arc1112,arc510,arc88,arc291,arc650,arc969,arc453,arc908,arc364,arc2851,arc1057,arc1436,arc1601,arc1148,arc2953,arc546,arc688,arc709,arc1282,arc767,arc2449,arc2111,arc4588,arc226,arc6565,arc2176,arc253,arc242,arc189,arc736,arc1611,arc625,arc2427,arc5348,arc144,arc349,arc759,arc2166,arc51,arc320,arc1386,arc2955,arc3564,arc5260,arc8556,arc3635,arc3740,arc3636,arc3691,arc3962,arc4089,arc4497,arc4914,arc5845,arc6222,arc6902,arc6903,arc6538,arc6904,arc6905,arc7122,arc7359,arc7123,arc7124,arc7360,arc7361,arc7624,arc7868,arc8519,arc7881,arc21605,arc12477,arc10294,arc21606,arc21607,arc11663,arc17638,arc12565,arc21608,arc9266,arc17573,arc12475,arc3426,arc1053,arc3858,arc2381,arc1091,arc2580,arc410,arc1161,arc264,arc856] (by decide +kernel)

private theorem box422_2 : Covered ⟨-68719476736, 0, 28432683499, -463856467968, 231928233984⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 347892350976⟩ :=
  @joinChecked ⟨-68719476736, 0, 28432683499, -463856467968, 231928233984⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 347892350976⟩ 3 (-231928233984) box422_0 box422_1

private theorem box422_3 : Covered ⟨-68719476736, 0, 28432683499, -463856467968, 347892350976⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 463856467968⟩ :=
  checkedPrune 55 (by decide +kernel)

private theorem box422_4 : Covered ⟨-68719476736, 0, 28432683499, -463856467968, 231928233984⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 0, 28432683499, -463856467968, 231928233984⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 463856467968⟩ 4 347892350976 box422_2 box422_3

theorem part422 : Covered ⟨-68719476736, 0, 28432683499, -463856467968, 231928233984⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 463856467968⟩ := box422_4

end C57a.Bloch
