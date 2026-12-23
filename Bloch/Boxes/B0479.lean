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
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T032
public import Bloch.Tiles.T035
public import Bloch.Tiles.T036
public import Bloch.Tiles.T039
public import Bloch.Tiles.T040
public import Bloch.Tiles.T045
public import Bloch.Tiles.T046
public import Bloch.Tiles.T057

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 2 excluded, 171 arcs.
private theorem box479_0 : Covered ⟨-64424509440, 28432683499, 0, -463856467968, -463856467968⟩ ⟨-60129542144, 42649025249, 14216341749, 0, -347892350976⟩ :=
  checkedPrune 19 (by decide +kernel)

private theorem box479_1 : Covered ⟨-64424509440, 28432683499, 0, -463856467968, -347892350976⟩ ⟨-60129542144, 42649025249, 14216341749, -231928233984, -231928233984⟩ :=
  checkedPrune 82 (by decide +kernel)

private theorem box479_2 : Covered ⟨-64424509440, 28432683499, 0, -231928233984, -347892350976⟩ ⟨-60129542144, 42649025249, 14216341749, -115964116992, -231928233984⟩ :=
  Cache.leaf 1367511718 5113247327 [arc3113,arc1375,arc716,arc9314,arc2765,arc2869,arc715,arc6540,arc4197,arc2672,arc2467,arc383,arc67,arc35,arc17,arc1062,arc1199,arc460,arc5250,arc231,arc888,arc899,arc289,arc574,arc478,arc203,arc233,arc5972,arc8886,arc8183,arc8539,arc8540,arc7889,arc7890,arc7891,arc6549,arc6550,arc6551,arc4987,arc17534,arc13677,arc13873,arc15512,arc15513,arc13874,arc15514,arc15515,arc15516,arc22034,arc15214,arc13648,arc4286,arc8241,arc1829,arc8851,arc5573,arc2543,arc3581,arc484,arc673,arc1262,arc6197,arc2336,arc3484,arc2565,arc1589,arc3343,arc768,arc609,arc2666,arc5728,arc2302,arc2021,arc5729,arc1113,arc8852,arc6893,arc4837,arc9725,arc13678,arc17535,arc17885,arc17536,arc17537,arc22035,arc17886,arc17887,arc17888,arc10853,arc11542,arc15262,arc17538,arc17539,arc15263,arc17889,arc22036,arc22037,arc12534,arc3804] (by decide +kernel)

private theorem box479_3 : Covered ⟨-64424509440, 28432683499, 0, -115964116992, -347892350976⟩ ⟨-60129542144, 42649025249, 14216341749, 0, -231928233984⟩ :=
  Cache.leaf 1402125760 4337347984 [arc4825,arc2915,arc6375,arc9314,arc7127,arc5959,arc8201,arc11633,arc22038,arc22039,arc22040,arc22041,arc22042,arc22043,arc17540,arc17541,arc17542,arc22044,arc17543,arc15264,arc4905,arc2672,arc459,arc383,arc67,arc35,arc17,arc4069,arc1199,arc460,arc5250,arc7349,arc3110,arc899,arc1477,arc2546,arc478,arc203,arc6252,arc15265,arc8869,arc10925,arc10233,arc1829,arc2602,arc5573,arc3527,arc3581,arc981,arc673,arc6336,arc5583,arc2336,arc1699,arc2565,arc10957,arc3343,arc2983,arc609,arc614,arc4915,arc2302,arc2021,arc6706,arc7350,arc8559,arc5584,arc1710,arc3528,arc2987,arc9259,arc5458] (by decide +kernel)

private theorem box479_4 : Covered ⟨-64424509440, 28432683499, 0, -231928233984, -347892350976⟩ ⟨-60129542144, 42649025249, 14216341749, 0, -231928233984⟩ :=
  @joinChecked ⟨-64424509440, 28432683499, 0, -231928233984, -347892350976⟩ ⟨-60129542144, 42649025249, 14216341749, 0, -231928233984⟩ 3 (-115964116992) box479_2 box479_3

private theorem box479_5 : Covered ⟨-64424509440, 28432683499, 0, -463856467968, -347892350976⟩ ⟨-60129542144, 42649025249, 14216341749, 0, -231928233984⟩ :=
  @joinChecked ⟨-64424509440, 28432683499, 0, -463856467968, -347892350976⟩ ⟨-60129542144, 42649025249, 14216341749, 0, -231928233984⟩ 3 (-231928233984) box479_1 box479_4

private theorem box479_6 : Covered ⟨-64424509440, 28432683499, 0, -463856467968, -463856467968⟩ ⟨-60129542144, 42649025249, 14216341749, 0, -231928233984⟩ :=
  @joinChecked ⟨-64424509440, 28432683499, 0, -463856467968, -463856467968⟩ ⟨-60129542144, 42649025249, 14216341749, 0, -231928233984⟩ 4 (-347892350976) box479_0 box479_5

theorem part479 : Covered ⟨-64424509440, 28432683499, 0, -463856467968, -463856467968⟩ ⟨-60129542144, 42649025249, 14216341749, 0, -231928233984⟩ := box479_6

end C57a.Bloch
