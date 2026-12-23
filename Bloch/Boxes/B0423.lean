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
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T032
public import Bloch.Tiles.T035
public import Bloch.Tiles.T039
public import Bloch.Tiles.T040
public import Bloch.Tiles.T045
public import Bloch.Tiles.T056

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 1 excluded, 212 arcs.
private theorem box423_0 : Covered ⟨-68719476736, 0, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 14216341749, 42649025249, 115964116992, 0⟩ :=
  Cache.leaf (-17524274) (-3172601362) [arc10851,arc1923,arc12571,arc6226,arc113,arc54,arc2357,arc1499,arc84,arc368,arc748,arc454,arc67,arc3425,arc3727,arc770,arc2673,arc442,arc360,arc66,arc1304,arc685,arc4682,arc1208,arc514,arc97,arc12572,arc21609,arc21610,arc21611,arc13605,arc17582,arc15309,arc17624,arc17625,arc17626,arc13682,arc3695,arc21612,arc17639,arc3485,arc11563,arc3272,arc8879,arc2428,arc1987,arc1020,arc1201,arc1849,arc3637,arc1297,arc1561,arc1699,arc2565,arc2949,arc5548,arc3079,arc7125,arc5343,arc4760,arc3482,arc5456,arc10855,arc4589,arc7669,arc3483,arc3270,arc7370,arc5734,arc15365,arc17640,arc15366,arc15367,arc15368,arc6231,arc1058,arc13598] (by decide +kernel)

private theorem box423_1 : Covered ⟨-68719476736, 0, 28432683499, 0, 0⟩ ⟨-64424509440, 14216341749, 42649025249, 115964116992, 463856467968⟩ :=
  Cache.leaf 463492289 (-3736657936) [arc5726,arc13601,arc17641,arc13692,arc21613,arc21614,arc21615,arc21616,arc17642,arc15290,arc5746,arc943,arc224,arc447,arc2698,arc106,arc101,arc107,arc151,arc138,arc142,arc176,arc216,arc2222,arc4996,arc364,arc1160,arc3166,arc1436,arc3807,arc5586,arc262,arc6377,arc13699,arc1871,arc17643,arc9708,arc12446,arc8520,arc8518,arc11569,arc17644,arc17645,arc12547,arc3744,arc1602,arc2143,arc1153,arc198,arc487,arc2743,arc5351,arc3392,arc2286,arc10229,arc12441,arc2401,arc1750,arc2821,arc290,arc1738,arc1850,arc5724,arc3426,arc1053,arc1711,arc1935,arc8866,arc9800,arc2480,arc933,arc4408,arc1396] (by decide +kernel)

private theorem box423_2 : Covered ⟨-68719476736, 0, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 14216341749, 42649025249, 115964116992, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 0, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 14216341749, 42649025249, 115964116992, 463856467968⟩ 4 0 box423_0 box423_1

private theorem box423_3 : Covered ⟨-68719476736, 0, 28432683499, 115964116992, -463856467968⟩ ⟨-64424509440, 14216341749, 42649025249, 231928233984, 463856467968⟩ :=
  Cache.leaf 147145764 (-2374940504) [arc1404,arc3697,arc12443,arc6378,arc224,arc113,arc54,arc2357,arc1499,arc84,arc368,arc748,arc383,arc5727,arc3397,arc7631,arc4284,arc6725,arc6539,arc3166,arc849,arc3807,arc5586,arc262,arc63,arc514,arc97,arc13600,arc3695,arc13602,arc7128,arc10238,arc10872,arc11564,arc1602,arc2143,arc1153,arc976,arc1201,arc1849,arc3637,arc1297,arc5708,arc1699,arc4281,arc11565,arc7372,arc10239,arc290,arc6717,arc1850,arc5724,arc3426,arc3204,arc4589,arc7669,arc3483,arc3270,arc626,arc824,arc15369,arc1702] (by decide +kernel)

private theorem box423_4 : Covered ⟨-68719476736, 0, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 14216341749, 42649025249, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 0, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 14216341749, 42649025249, 231928233984, 463856467968⟩ 3 115964116992 box423_2 box423_3

private theorem box423_5 : Covered ⟨-68719476736, 0, 28432683499, 231928233984, -463856467968⟩ ⟨-64424509440, 14216341749, 42649025249, 463856467968, 463856467968⟩ :=
  checkedPrune 54 (by decide +kernel)

private theorem box423_6 : Covered ⟨-68719476736, 0, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 14216341749, 42649025249, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 0, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 14216341749, 42649025249, 463856467968, 463856467968⟩ 3 231928233984 box423_4 box423_5

theorem part423 : Covered ⟨-68719476736, 0, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 14216341749, 42649025249, 463856467968, 463856467968⟩ := box423_6

end C57a.Bloch
