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
public import Bloch.Tiles.T011
public import Bloch.Tiles.T012
public import Bloch.Tiles.T013
public import Bloch.Tiles.T014
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T030
public import Bloch.Tiles.T032
public import Bloch.Tiles.T035
public import Bloch.Tiles.T040
public import Bloch.Tiles.T045
public import Bloch.Tiles.T046
public import Bloch.Tiles.T056

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 1 excluded, 136 arcs.
private theorem box435_0 : Covered ⟨-68719476736, 0, 42649025249, 0, -463856467968⟩ ⟨-64424509440, 14216341749, 56865366999, 231928233984, 0⟩ :=
  Cache.leaf 124273840 (-3412576006) [arc5251,arc1923,arc8571,arc2038,arc113,arc54,arc96,arc1499,arc84,arc368,arc748,arc454,arc67,arc3425,arc3727,arc770,arc2673,arc811,arc411,arc66,arc3568,arc685,arc262,arc63,arc514,arc97,arc12572,arc15387,arc21659,arc12478,arc7105,arc4753,arc3485,arc11563,arc3272,arc1074,arc2428,arc1987,arc976,arc1201,arc1849,arc1760,arc1297,arc2336,arc1699,arc2565,arc2949,arc5548,arc3079,arc7125,arc5470,arc1441,arc3482,arc3426,arc3204,arc4589,arc7669,arc3483,arc3270,arc626,arc10279,arc6231,arc2855,arc1289] (by decide +kernel)

private theorem box435_1 : Covered ⟨-68719476736, 0, 42649025249, 0, 0⟩ ⟨-64424509440, 14216341749, 56865366999, 231928233984, 463856467968⟩ :=
  Cache.leaf 124273840 (-3412576006) [arc21660,arc17641,arc10244,arc21661,arc17642,arc8918,arc9330,arc5261,arc943,arc224,arc113,arc54,arc718,arc101,arc107,arc116,arc138,arc142,arc176,arc216,arc2222,arc4996,arc364,arc6539,arc3166,arc849,arc3807,arc2635,arc262,arc63,arc13699,arc17670,arc21662,arc9708,arc5963,arc13700,arc21663,arc21664,arc13757,arc17644,arc17645,arc21665,arc21666,arc21667,arc1602,arc2143,arc1153,arc976,arc1201,arc2743,arc5351,arc3392,arc2286,arc1052,arc1195,arc1592,arc1750,arc2821,arc290,arc1738,arc4923,arc1675,arc3426,arc3204,arc4589,arc3082,arc9808,arc9800,arc2480,arc933,arc548,arc1396] (by decide +kernel)

private theorem box435_2 : Covered ⟨-68719476736, 0, 42649025249, 0, -463856467968⟩ ⟨-64424509440, 14216341749, 56865366999, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 0, 42649025249, 0, -463856467968⟩ ⟨-64424509440, 14216341749, 56865366999, 231928233984, 463856467968⟩ 4 0 box435_0 box435_1

private theorem box435_3 : Covered ⟨-68719476736, 0, 42649025249, 231928233984, -463856467968⟩ ⟨-64424509440, 14216341749, 56865366999, 463856467968, 463856467968⟩ :=
  checkedPrune 54 (by decide +kernel)

private theorem box435_4 : Covered ⟨-68719476736, 0, 42649025249, 0, -463856467968⟩ ⟨-64424509440, 14216341749, 56865366999, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 0, 42649025249, 0, -463856467968⟩ ⟨-64424509440, 14216341749, 56865366999, 463856467968, 463856467968⟩ 3 231928233984 box435_2 box435_3

theorem part435 : Covered ⟨-68719476736, 0, 42649025249, 0, -463856467968⟩ ⟨-64424509440, 14216341749, 56865366999, 463856467968, 463856467968⟩ := box435_4

end C57a.Bloch
