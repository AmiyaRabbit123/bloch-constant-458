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
public import Bloch.Tiles.T029
public import Bloch.Tiles.T032
public import Bloch.Tiles.T035
public import Bloch.Tiles.T039
public import Bloch.Tiles.T040
public import Bloch.Tiles.T045

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 3 excluded, 125 arcs.
private theorem box425_0 : Covered ⟨-68719476736, 14216341749, 28432683499, -463856467968, -463856467968⟩ ⟨-64424509440, 28432683499, 42649025249, 0, -347892350976⟩ :=
  checkedPrune 59 (by decide +kernel)

private theorem box425_1 : Covered ⟨-68719476736, 14216341749, 28432683499, -463856467968, -347892350976⟩ ⟨-64424509440, 28432683499, 42649025249, 0, -289910292480⟩ :=
  checkedPrune 59 (by decide +kernel)

private theorem box425_2 : Covered ⟨-68719476736, 14216341749, 28432683499, -463856467968, -289910292480⟩ ⟨-64424509440, 28432683499, 42649025249, -231928233984, -231928233984⟩ :=
  checkedPrune 58 (by decide +kernel)

private theorem box425_3 : Covered ⟨-68719476736, 14216341749, 28432683499, -231928233984, -289910292480⟩ ⟨-64424509440, 28432683499, 42649025249, 0, -231928233984⟩ :=
  Cache.leaf (-210966943) (-6573609320) [arc202,arc1134,arc642,arc2372,arc4390,arc2869,arc2566,arc1499,arc1792,arc2032,arc2031,arc383,arc67,arc35,arc17,arc1062,arc1199,arc442,arc4999,arc5686,arc1304,arc791,arc210,arc1208,arc201,arc97,arc717,arc3191,arc1462,arc4071,arc3668,arc3669,arc1608,arc3190,arc4469,arc1020,arc445,arc5429,arc1760,arc1297,arc1561,arc3788,arc9675,arc9222,arc10791,arc11454,arc7577,arc8124,arc12552,arc13607,arc15267,arc13681,arc10274,arc9220,arc7826,arc7827,arc7828,arc6864,arc7314,arc6866,arc6508,arc8125,arc3843,arc1589,arc822,arc768,arc609,arc2096,arc584,arc3728,arc3582,arc1836,arc312,arc4279,arc2582,arc3379,arc15161,arc17651,arc15162,arc15163,arc15164,arc15165,arc7650,arc7901,arc5587,arc5078,arc5079,arc4812,arc4813,arc4659,arc4321,arc4322,arc4266,arc4393,arc4563,arc4564,arc4072,arc4073,arc3942,arc3943,arc3789,arc3790,arc3670,arc3791,arc3583,arc3344,arc3297,arc2870,arc2514,arc2399,arc2187,arc2072,arc2073,arc2066,arc2015,arc2047,arc1981,arc12543,arc15281,arc13687,arc12574,arc15376,arc9742,arc7102,arc820] (by decide +kernel)

private theorem box425_4 : Covered ⟨-68719476736, 14216341749, 28432683499, -463856467968, -289910292480⟩ ⟨-64424509440, 28432683499, 42649025249, 0, -231928233984⟩ :=
  @joinChecked ⟨-68719476736, 14216341749, 28432683499, -463856467968, -289910292480⟩ ⟨-64424509440, 28432683499, 42649025249, 0, -231928233984⟩ 3 (-231928233984) box425_2 box425_3

private theorem box425_5 : Covered ⟨-68719476736, 14216341749, 28432683499, -463856467968, -347892350976⟩ ⟨-64424509440, 28432683499, 42649025249, 0, -231928233984⟩ :=
  @joinChecked ⟨-68719476736, 14216341749, 28432683499, -463856467968, -347892350976⟩ ⟨-64424509440, 28432683499, 42649025249, 0, -231928233984⟩ 4 (-289910292480) box425_1 box425_4

private theorem box425_6 : Covered ⟨-68719476736, 14216341749, 28432683499, -463856467968, -463856467968⟩ ⟨-64424509440, 28432683499, 42649025249, 0, -231928233984⟩ :=
  @joinChecked ⟨-68719476736, 14216341749, 28432683499, -463856467968, -463856467968⟩ ⟨-64424509440, 28432683499, 42649025249, 0, -231928233984⟩ 4 (-347892350976) box425_0 box425_5

theorem part425 : Covered ⟨-68719476736, 14216341749, 28432683499, -463856467968, -463856467968⟩ ⟨-64424509440, 28432683499, 42649025249, 0, -231928233984⟩ := box425_6

end C57a.Bloch
