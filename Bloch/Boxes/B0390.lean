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
public import Bloch.Tiles.T055

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 0 excluded, 203 arcs.
private theorem box390_0 : Covered ⟨-64424509440, 14216341749, 0, 0, -463856467968⟩ ⟨-60129542144, 28432683499, 14216341749, 231928233984, 0⟩ :=
  Cache.leaf 546638584 557430267 [arc5251,arc4591,arc10852,arc6226,arc1676,arc8563,arc6716,arc1499,arc1792,arc368,arc3956,arc454,arc67,arc3425,arc3727,arc1130,arc1552,arc442,arc411,arc66,arc43,arc1411,arc2142,arc3694,arc3391,arc3693,arc9718,arc17545,arc17546,arc13682,arc15268,arc6111,arc6242,arc2242,arc7659,arc2198,arc3083,arc4501,arc9720,arc976,arc1201,arc1849,arc3637,arc5583,arc2336,arc1699,arc2565,arc2949,arc7908,arc3079,arc7125,arc614,arc1441,arc3482,arc6376,arc3698,arc6733,arc3045,arc3483,arc1710,arc21467,arc17547,arc17548,arc21468,arc13683,arc17549,arc17550,arc15269,arc6909,arc7629,arc1058,arc2071] (by decide +kernel)

private theorem box390_1 : Covered ⟨-64424509440, 14216341749, 0, 0, 0⟩ ⟨-60129542144, 28432683499, 14216341749, 231928233984, 463856467968⟩ :=
  Cache.leaf 491118218 (-1273498002) [arc2022,arc11549,arc7870,arc15270,arc10276,arc11635,arc5261,arc2130,arc2744,arc6227,arc2764,arc106,arc101,arc107,arc151,arc138,arc142,arc176,arc6218,arc2222,arc4996,arc364,arc857,arc1057,arc1436,arc1114,arc1411,arc2142,arc6377,arc6098,arc1871,arc2675,arc10930,arc17529,arc8520,arc3748,arc9313,arc17551,arc15119,arc13578,arc21469,arc21470,arc21471,arc1602,arc2143,arc1153,arc976,arc487,arc2743,arc5351,arc3392,arc11551,arc11552,arc4024,arc1592,arc1750,arc2821,arc290,arc6717,arc1850,arc1675,arc3426,arc3204,arc3529,arc7873,arc4351,arc3859,arc4151,arc9733,arc12459,arc7630] (by decide +kernel)

private theorem box390_2 : Covered ⟨-64424509440, 14216341749, 0, 0, -463856467968⟩ ⟨-60129542144, 28432683499, 14216341749, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-64424509440, 14216341749, 0, 0, -463856467968⟩ ⟨-60129542144, 28432683499, 14216341749, 231928233984, 463856467968⟩ 4 0 box390_0 box390_1

private theorem box390_3 : Covered ⟨-64424509440, 14216341749, 0, 231928233984, -463856467968⟩ ⟨-60129542144, 28432683499, 14216341749, 463856467968, 463856467968⟩ :=
  Cache.leaf 301358543 (-427552891) [arc9277,arc5968,arc2547,arc1646,arc6227,arc2764,arc2357,arc1499,arc84,arc368,arc748,arc156,arc5727,arc6101,arc7631,arc4284,arc1470,arc6539,arc1057,arc1436,arc1114,arc1411,arc2142,arc3694,arc3391,arc3693,arc8172,arc11553,arc11554,arc7128,arc10238,arc9734,arc17370,arc2143,arc1153,arc976,arc1201,arc1849,arc3637,arc5583,arc17371,arc7129,arc4281,arc13684,arc7372,arc10239,arc290,arc2195,arc661,arc1675,arc2519,arc3204,arc3395,arc3045,arc1872,arc3530,arc4409,arc824,arc2062,arc10858] (by decide +kernel)

private theorem box390_4 : Covered ⟨-64424509440, 14216341749, 0, 0, -463856467968⟩ ⟨-60129542144, 28432683499, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-64424509440, 14216341749, 0, 0, -463856467968⟩ ⟨-60129542144, 28432683499, 14216341749, 463856467968, 463856467968⟩ 3 231928233984 box390_2 box390_3

theorem part390 : Covered ⟨-64424509440, 14216341749, 0, 0, -463856467968⟩ ⟨-60129542144, 28432683499, 14216341749, 463856467968, 463856467968⟩ := box390_4

end C57a.Bloch
