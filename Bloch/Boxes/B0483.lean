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
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T033
public import Bloch.Tiles.T035
public import Bloch.Tiles.T039
public import Bloch.Tiles.T045
public import Bloch.Tiles.T057

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 0 excluded, 197 arcs.
private theorem box483_0 : Covered ⟨-64424509440, 28432683499, 0, 0, -463856467968⟩ ⟨-60129542144, 42649025249, 14216341749, 231928233984, 0⟩ :=
  Cache.leaf 528608691 (-374535617) [arc5251,arc4591,arc10852,arc6226,arc1676,arc2764,arc2357,arc1499,arc1792,arc368,arc459,arc454,arc67,arc3425,arc3727,arc1130,arc1552,arc442,arc360,arc66,arc43,arc685,arc2142,arc3694,arc3391,arc3693,arc9718,arc11535,arc13682,arc15268,arc6111,arc12682,arc17639,arc2242,arc7659,arc2198,arc3083,arc2428,arc9720,arc976,arc1201,arc1849,arc3637,arc5583,arc2336,arc1699,arc3169,arc2949,arc7908,arc3079,arc1514,arc740,arc1441,arc3482,arc6376,arc3698,arc3395,arc3045,arc1872,arc1710,arc9719,arc13683,arc22075,arc15269,arc6909,arc7629,arc1058,arc2071] (by decide +kernel)

private theorem box483_1 : Covered ⟨-64424509440, 28432683499, 0, 0, 0⟩ ⟨-60129542144, 42649025249, 14216341749, 231928233984, 463856467968⟩ :=
  Cache.leaf 958135232 (-2120767055) [arc2022,arc15298,arc7870,arc15270,arc10276,arc11635,arc5261,arc2130,arc1646,arc9722,arc2764,arc680,arc101,arc656,arc151,arc138,arc142,arc176,arc216,arc2222,arc4996,arc364,arc857,arc1057,arc1436,arc1114,arc1411,arc2142,arc6377,arc6098,arc1871,arc2675,arc6251,arc12683,arc7171,arc3748,arc9313,arc17551,arc15119,arc22076,arc9268,arc1602,arc2143,arc1153,arc976,arc487,arc2743,arc5351,arc3392,arc2286,arc11552,arc1195,arc1592,arc1750,arc2821,arc290,arc400,arc1850,arc1675,arc3426,arc3204,arc3529,arc2678,arc4351,arc3859,arc2335,arc3599,arc4408,arc1396] (by decide +kernel)

private theorem box483_2 : Covered ⟨-64424509440, 28432683499, 0, 0, -463856467968⟩ ⟨-60129542144, 42649025249, 14216341749, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-64424509440, 28432683499, 0, 0, -463856467968⟩ ⟨-60129542144, 42649025249, 14216341749, 231928233984, 463856467968⟩ 4 0 box483_0 box483_1

private theorem box483_3 : Covered ⟨-64424509440, 28432683499, 0, 231928233984, -463856467968⟩ ⟨-60129542144, 42649025249, 14216341749, 463856467968, 463856467968⟩ :=
  Cache.leaf 528614411 (-374557972) [arc9277,arc5968,arc2547,arc1646,arc9368,arc2764,arc2357,arc1499,arc84,arc368,arc748,arc156,arc5727,arc6101,arc7631,arc4284,arc1470,arc1160,arc1057,arc1233,arc1114,arc1411,arc2142,arc3694,arc3391,arc3693,arc8172,arc11553,arc11554,arc7128,arc10238,arc9734,arc1602,arc2143,arc1153,arc976,arc1201,arc1849,arc3637,arc5583,arc5708,arc7129,arc4281,arc13684,arc7372,arc3053,arc290,arc2195,arc661,arc1675,arc2519,arc3698,arc3395,arc3045,arc1872,arc3530,arc626,arc824,arc2062,arc10858] (by decide +kernel)

private theorem box483_4 : Covered ⟨-64424509440, 28432683499, 0, 0, -463856467968⟩ ⟨-60129542144, 42649025249, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-64424509440, 28432683499, 0, 0, -463856467968⟩ ⟨-60129542144, 42649025249, 14216341749, 463856467968, 463856467968⟩ 3 231928233984 box483_2 box483_3

theorem part483 : Covered ⟨-64424509440, 28432683499, 0, 0, -463856467968⟩ ⟨-60129542144, 42649025249, 14216341749, 463856467968, 463856467968⟩ := box483_4

end C57a.Bloch
