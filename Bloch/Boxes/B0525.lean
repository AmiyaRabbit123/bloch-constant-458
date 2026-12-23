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
public import Bloch.Tiles.T022
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T027
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T033
public import Bloch.Tiles.T035
public import Bloch.Tiles.T036
public import Bloch.Tiles.T039
public import Bloch.Tiles.T040
public import Bloch.Tiles.T045
public import Bloch.Tiles.T046
public import Bloch.Tiles.T047
public import Bloch.Tiles.T058

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 0 excluded, 155 arcs.
private theorem box525_0 : Covered ⟨-64424509440, 42649025249, 0, 0, -463856467968⟩ ⟨-60129542144, 56865366999, 14216341749, 463856467968, 0⟩ :=
  Cache.leaf 1168378084 1273262887 [arc5251,arc4591,arc6953,arc22409,arc1676,arc8563,arc2357,arc1499,arc1792,arc368,arc459,arc454,arc67,arc3425,arc3727,arc1130,arc706,arc4516,arc360,arc66,arc1114,arc6224,arc2142,arc3694,arc3391,arc3693,arc9718,arc11535,arc13568,arc15258,arc22410,arc15674,arc10385,arc6111,arc11820,arc11043,arc22411,arc11821,arc13955,arc15708,arc2723,arc22412,arc15709,arc13956,arc2242,arc7659,arc2198,arc3083,arc2428,arc1153,arc976,arc1201,arc1849,arc3637,arc5583,arc2336,arc1699,arc3169,arc2949,arc7908,arc3079,arc359,arc740,arc1441,arc4686,arc5272,arc3698,arc6733,arc5860,arc1872,arc1710,arc9719,arc15710,arc6909,arc7629,arc1058,arc15490] (by decide +kernel)

private theorem box525_1 : Covered ⟨-64424509440, 42649025249, 0, 0, 0⟩ ⟨-60129542144, 56865366999, 14216341749, 463856467968, 463856467968⟩ :=
  Cache.leaf 1105297753 (-1928074929) [arc2022,arc9721,arc15270,arc9394,arc5261,arc2130,arc1646,arc3172,arc2764,arc680,arc101,arc656,arc151,arc138,arc117,arc176,arc216,arc208,arc4996,arc364,arc857,arc1057,arc1436,arc1114,arc1411,arc2142,arc6377,arc6098,arc10227,arc2675,arc6251,arc12683,arc7171,arc3748,arc22413,arc11807,arc11041,arc22414,arc18092,arc15678,arc15679,arc15680,arc22415,arc22416,arc15711,arc11007,arc22417,arc22418,arc17661,arc9268,arc1602,arc2143,arc1153,arc976,arc1201,arc17950,arc5351,arc3392,arc2286,arc1052,arc1195,arc1592,arc1750,arc51,arc290,arc400,arc1850,arc1675,arc2519,arc4292,arc3395,arc2678,arc4351,arc3859,arc2335,arc3599,arc4408,arc7630] (by decide +kernel)

private theorem box525_2 : Covered ⟨-64424509440, 42649025249, 0, 0, -463856467968⟩ ⟨-60129542144, 56865366999, 14216341749, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-64424509440, 42649025249, 0, 0, -463856467968⟩ ⟨-60129542144, 56865366999, 14216341749, 463856467968, 463856467968⟩ 4 0 box525_0 box525_1

theorem part525 : Covered ⟨-64424509440, 42649025249, 0, 0, -463856467968⟩ ⟨-60129542144, 56865366999, 14216341749, 463856467968, 463856467968⟩ := box525_2

end C57a.Bloch
