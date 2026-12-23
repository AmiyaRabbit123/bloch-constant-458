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
public import Bloch.Tiles.T014
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T032
public import Bloch.Tiles.T035
public import Bloch.Tiles.T039
public import Bloch.Tiles.T045
public import Bloch.Tiles.T054
public import Bloch.Tiles.T055

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 5 covered, 0 excluded, 317 arcs.
private theorem box265_0 : Covered ⟨-64424509440, 0, 0, 0, -463856467968⟩ ⟨-60129542144, 14216341749, 14216341749, 115964116992, -231928233984⟩ :=
  Cache.leaf (-31886850) (-971755673) [arc15117,arc4997,arc17360,arc13572,arc7127,arc3523,arc2566,arc1499,arc1792,arc2032,arc459,arc383,arc67,arc3425,arc3727,arc4069,arc9717,arc8502,arc15092,arc6906,arc3110,arc791,arc4831,arc1208,arc3391,arc3693,arc21115,arc21116,arc21117,arc21118,arc21119,arc15095,arc12438,arc10224,arc17361,arc21120,arc21121,arc21122,arc4501,arc7369,arc3742,arc981,arc1849,arc3637,arc5583,arc2336,arc1699,arc2565,arc2949,arc5548,arc2983,arc21123,arc1894,arc4915,arc17362,arc3582,arc10855,arc17363,arc7576,arc3483,arc3270,arc7370,arc6909,arc7629,arc1058,arc5352] (by decide +kernel)

private theorem box265_1 : Covered ⟨-64424509440, 0, 0, 0, -231928233984⟩ ⟨-60129542144, 14216341749, 14216341749, 115964116992, 0⟩ :=
  Cache.leaf 82128336 (-497388128) [arc10851,arc12439,arc10852,arc13572,arc7625,arc2319,arc6716,arc1499,arc1792,arc151,arc3956,arc383,arc67,arc3425,arc2222,arc770,arc2673,arc442,arc360,arc66,arc43,arc46,arc57,arc1208,arc3391,arc17364,arc7371,arc3695,arc17335,arc11538,arc12440,arc17336,arc10226,arc4501,arc1987,arc1020,arc1201,arc1849,arc3637,arc8169,arc5708,arc1699,arc2565,arc2949,arc897,arc3079,arc7125,arc614,arc1441,arc3482,arc5456,arc10855,arc10237,arc3045,arc3483,arc2794,arc2581,arc2144,arc1430,arc1702] (by decide +kernel)

private theorem box265_2 : Covered ⟨-64424509440, 0, 0, 0, -463856467968⟩ ⟨-60129542144, 14216341749, 14216341749, 115964116992, 0⟩ :=
  @joinChecked ⟨-64424509440, 0, 0, 0, -463856467968⟩ ⟨-60129542144, 14216341749, 14216341749, 115964116992, 0⟩ 4 (-231928233984) box265_0 box265_1

private theorem box265_3 : Covered ⟨-64424509440, 0, 0, 115964116992, -463856467968⟩ ⟨-60129542144, 14216341749, 14216341749, 231928233984, 0⟩ :=
  Cache.leaf 82123530 (-497425919) [arc5251,arc17365,arc10852,arc6226,arc7625,arc11537,arc6716,arc1499,arc1792,arc368,arc748,arc3965,arc9276,arc3425,arc3727,arc11547,arc6381,arc9732,arc411,arc66,arc1304,arc685,arc2142,arc3694,arc3391,arc3693,arc8172,arc12438,arc12458,arc17333,arc15118,arc17366,arc10226,arc21124,arc9720,arc976,arc1201,arc1849,arc3637,arc5583,arc5708,arc21125,arc21126,arc2949,arc5548,arc4998,arc6542,arc10856,arc4760,arc3482,arc5456,arc3204,arc4589,arc3045,arc3483,arc3270,arc4409,arc7629,arc11548,arc5352] (by decide +kernel)

private theorem box265_4 : Covered ⟨-64424509440, 0, 0, 0, -463856467968⟩ ⟨-60129542144, 14216341749, 14216341749, 231928233984, 0⟩ :=
  @joinChecked ⟨-64424509440, 0, 0, 0, -463856467968⟩ ⟨-60129542144, 14216341749, 14216341749, 231928233984, 0⟩ 3 115964116992 box265_2 box265_3

private theorem box265_5 : Covered ⟨-64424509440, 0, 0, 0, 0⟩ ⟨-60129542144, 14216341749, 14216341749, 231928233984, 463856467968⟩ :=
  Cache.leaf 162753744 (-778535944) [arc2022,arc11549,arc7870,arc21127,arc21128,arc17367,arc21129,arc11550,arc17368,arc10857,arc6227,arc2764,arc106,arc101,arc107,arc151,arc88,arc142,arc176,arc6218,arc2222,arc4996,arc364,arc1160,arc1057,arc1436,arc1114,arc1411,arc2142,arc6377,arc6098,arc10227,arc2675,arc15096,arc13574,arc8520,arc21130,arc17369,arc15119,arc13578,arc21131,arc21132,arc21133,arc1602,arc2143,arc6718,arc976,arc487,arc2743,arc5351,arc3392,arc11551,arc11552,arc4024,arc2401,arc897,arc2821,arc290,arc6717,arc1850,arc1675,arc3426,arc3204,arc4589,arc7873,arc15120,arc3859,arc4151,arc9733,arc12459,arc7630] (by decide +kernel)

private theorem box265_6 : Covered ⟨-64424509440, 0, 0, 0, -463856467968⟩ ⟨-60129542144, 14216341749, 14216341749, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-64424509440, 0, 0, 0, -463856467968⟩ ⟨-60129542144, 14216341749, 14216341749, 231928233984, 463856467968⟩ 4 0 box265_4 box265_5

private theorem box265_7 : Covered ⟨-64424509440, 0, 0, 231928233984, -463856467968⟩ ⟨-60129542144, 14216341749, 14216341749, 463856467968, 463856467968⟩ :=
  Cache.leaf 83919514 (-491245907) [arc9277,arc5968,arc2547,arc10857,arc6227,arc11537,arc6716,arc1499,arc84,arc368,arc748,arc21134,arc5727,arc6101,arc7631,arc4284,arc1470,arc6539,arc3166,arc1436,arc1114,arc1411,arc2142,arc3694,arc3391,arc17364,arc8172,arc11553,arc11554,arc7128,arc10238,arc9734,arc17370,arc2143,arc6718,arc976,arc1201,arc1849,arc3637,arc5583,arc17371,arc7129,arc4281,arc21135,arc7372,arc10239,arc6542,arc2195,arc661,arc1675,arc3426,arc3204,arc4589,arc3045,arc3483,arc2794,arc4409,arc824,arc2062,arc10858] (by decide +kernel)

private theorem box265_8 : Covered ⟨-64424509440, 0, 0, 0, -463856467968⟩ ⟨-60129542144, 14216341749, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-64424509440, 0, 0, 0, -463856467968⟩ ⟨-60129542144, 14216341749, 14216341749, 463856467968, 463856467968⟩ 3 231928233984 box265_6 box265_7

theorem part265 : Covered ⟨-64424509440, 0, 0, 0, -463856467968⟩ ⟨-60129542144, 14216341749, 14216341749, 463856467968, 463856467968⟩ := box265_8

end C57a.Bloch
