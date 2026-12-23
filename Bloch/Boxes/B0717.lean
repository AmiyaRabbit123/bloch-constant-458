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
public import Bloch.Tiles.T021
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T027
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T033
public import Bloch.Tiles.T035
public import Bloch.Tiles.T036
public import Bloch.Tiles.T040
public import Bloch.Tiles.T041
public import Bloch.Tiles.T042
public import Bloch.Tiles.T046
public import Bloch.Tiles.T047
public import Bloch.Tiles.T048
public import Bloch.Tiles.T049
public import Bloch.Tiles.T062

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 5 covered, 1 excluded, 422 arcs.
private theorem box717_0 : Covered ⟨-60129542144, 56865366999, 0, -463856467968, -231928233984⟩ ⟨-55834574848, 71081708748, 14216341749, -347892350976, 0⟩ :=
  checkedPrune 47 (by decide +kernel)

private theorem box717_1 : Covered ⟨-60129542144, 56865366999, 0, -347892350976, -231928233984⟩ ⟨-55834574848, 71081708748, 14216341749, -231928233984, -115964116992⟩ :=
  Cache.leaf 1439908118 5055326425 [arc2653,arc532,arc1090,arc868,arc2765,arc970,arc715,arc52,arc11045,arc24082,arc12677,arc15520,arc15521,arc15522,arc15523,arc18576,arc13875,arc24083,arc8868,arc4152,arc365,arc4513,arc67,arc35,arc17,arc20,arc1802,arc81,arc5,arc1027,arc1421,arc699,arc289,arc280,arc478,arc203,arc233,arc696,arc1126,arc2141,arc922,arc950,arc958,arc887,arc7470,arc6988,arc6434,arc6433,arc6016,arc5111,arc24084,arc12980,arc9956,arc9462,arc276,arc407,arc848,arc357,arc387,arc484,arc10,arc331,arc356,arc12,arc4,arc45,arc1448,arc1348,arc768,arc39,arc91,arc29,arc672,arc272,arc1466,arc1113,arc300,arc309,arc1647,arc2921,arc5868,arc7672,arc6933,arc3316] (by decide +kernel)

private theorem box717_2 : Covered ⟨-60129542144, 56865366999, 0, -347892350976, -115964116992⟩ ⟨-55834574848, 71081708748, 14216341749, -289910292480, -57982058496⟩ :=
  Cache.leaf 1254806589 5592716139 [arc8232,arc2404,arc841,arc2145,arc5873,arc798,arc1078,arc970,arc513,arc52,arc11,arc1451,arc365,arc319,arc67,arc35,arc17,arc20,arc2,arc14128,arc5,arc7,arc394,arc699,arc289,arc280,arc446,arc203,arc233,arc696,arc879,arc1029,arc8301,arc2269,arc2353,arc2516,arc2624,arc2783,arc2942,arc3107,arc3557,arc5233,arc18485,arc10447,arc4289,arc1585,arc276,arc407,arc559,arc357,arc387,arc297,arc10,arc0,arc2050,arc603,arc4,arc45,arc1,arc3,arc528,arc39,arc91,arc29,arc13,arc272,arc241,arc616,arc300,arc309,arc3436,arc1626,arc530,arc7672,arc6933,arc24085,arc24086,arc24087,arc24088,arc24089,arc10357,arc17986] (by decide +kernel)

private theorem box717_3 : Covered ⟨-60129542144, 56865366999, 0, -289910292480, -115964116992⟩ ⟨-55834574848, 71081708748, 14216341749, -231928233984, -57982058496⟩ :=
  Cache.leaf 1246993359 5396668674 [arc2653,arc532,arc5873,arc798,arc864,arc970,arc6552,arc52,arc3815,arc9370,arc19048,arc19049,arc24090,arc24091,arc16195,arc16196,arc16197,arc13897,arc19050,arc18096,arc19051,arc24092,arc24093,arc24094,arc15457,arc24095,arc15450,arc4836,arc4212,arc383,arc67,arc35,arc17,arc20,arc2,arc42,arc5,arc7,arc394,arc699,arc289,arc280,arc446,arc203,arc233,arc696,arc879,arc2124,arc1032,arc276,arc1092,arc559,arc357,arc387,arc297,arc10,arc0,arc161,arc12,arc4,arc45,arc1,arc3,arc528,arc39,arc91,arc29,arc672,arc272,arc1466,arc366,arc300,arc309,arc564,arc1626,arc3111,arc720,arc3348] (by decide +kernel)

private theorem box717_4 : Covered ⟨-60129542144, 56865366999, 0, -347892350976, -115964116992⟩ ⟨-55834574848, 71081708748, 14216341749, -231928233984, -57982058496⟩ :=
  @joinChecked ⟨-60129542144, 56865366999, 0, -347892350976, -115964116992⟩ ⟨-55834574848, 71081708748, 14216341749, -231928233984, -57982058496⟩ 3 (-289910292480) box717_2 box717_3

private theorem box717_5 : Covered ⟨-60129542144, 56865366999, 0, -347892350976, -57982058496⟩ ⟨-55834574848, 71081708748, 14216341749, -289910292480, 0⟩ :=
  Cache.leaf 1072004769 5952991761 [arc2220,arc3041,arc5158,arc5444,arc6391,arc13641,arc24096,arc24097,arc14105,arc841,arc532,arc1334,arc798,arc8312,arc551,arc513,arc52,arc11,arc1401,arc11713,arc4212,arc319,arc67,arc35,arc17,arc20,arc2,arc42,arc5,arc7,arc394,arc607,arc1182,arc280,arc446,arc638,arc233,arc696,arc879,arc1465,arc3142,arc1400,arc1540,arc1719,arc1846,arc2094,arc2164,arc2269,arc2353,arc2516,arc2624,arc2783,arc2942,arc3107,arc3557,arc3952,arc4141,arc4820,arc5830,arc7387,arc9759,arc4200,arc4289,arc24098,arc276,arc1092,arc559,arc357,arc387,arc297,arc10,arc0,arc9,arc12,arc4,arc45,arc1,arc3,arc51,arc39,arc91,arc29,arc13,arc272,arc241,arc616,arc855,arc309,arc3436,arc3816,arc4933,arc1453,arc951,arc1736] (by decide +kernel)

private theorem box717_6 : Covered ⟨-60129542144, 56865366999, 0, -289910292480, -57982058496⟩ ⟨-55834574848, 71081708748, 14216341749, -231928233984, 0⟩ :=
  Cache.leaf 1080737357 5712371734 [arc4668,arc841,arc532,arc5873,arc798,arc8312,arc551,arc513,arc52,arc11,arc3639,arc7677,arc9372,arc15458,arc13819,arc13902,arc15568,arc15569,arc15570,arc15906,arc19052,arc24099,arc24100,arc24101,arc24102,arc24103,arc24104,arc24105,arc24106,arc24107,arc24108,arc24109,arc24110,arc1999,arc4026,arc67,arc35,arc17,arc20,arc2,arc42,arc5,arc7,arc394,arc699,arc289,arc280,arc446,arc203,arc233,arc696,arc879,arc2124,arc1766,arc1341,arc276,arc1092,arc559,arc357,arc3240,arc297,arc10,arc0,arc322,arc12,arc4,arc45,arc1,arc3,arc51,arc39,arc91,arc29,arc13,arc272,arc241,arc366,arc855,arc309,arc2259,arc1626,arc4933,arc12984,arc1464] (by decide +kernel)

private theorem box717_7 : Covered ⟨-60129542144, 56865366999, 0, -347892350976, -57982058496⟩ ⟨-55834574848, 71081708748, 14216341749, -231928233984, 0⟩ :=
  @joinChecked ⟨-60129542144, 56865366999, 0, -347892350976, -57982058496⟩ ⟨-55834574848, 71081708748, 14216341749, -231928233984, 0⟩ 3 (-289910292480) box717_5 box717_6

private theorem box717_8 : Covered ⟨-60129542144, 56865366999, 0, -347892350976, -115964116992⟩ ⟨-55834574848, 71081708748, 14216341749, -231928233984, 0⟩ :=
  @joinChecked ⟨-60129542144, 56865366999, 0, -347892350976, -115964116992⟩ ⟨-55834574848, 71081708748, 14216341749, -231928233984, 0⟩ 4 (-57982058496) box717_4 box717_7

private theorem box717_9 : Covered ⟨-60129542144, 56865366999, 0, -347892350976, -231928233984⟩ ⟨-55834574848, 71081708748, 14216341749, -231928233984, 0⟩ :=
  @joinChecked ⟨-60129542144, 56865366999, 0, -347892350976, -231928233984⟩ ⟨-55834574848, 71081708748, 14216341749, -231928233984, 0⟩ 4 (-115964116992) box717_1 box717_8

private theorem box717_10 : Covered ⟨-60129542144, 56865366999, 0, -463856467968, -231928233984⟩ ⟨-55834574848, 71081708748, 14216341749, -231928233984, 0⟩ :=
  @joinChecked ⟨-60129542144, 56865366999, 0, -463856467968, -231928233984⟩ ⟨-55834574848, 71081708748, 14216341749, -231928233984, 0⟩ 3 (-347892350976) box717_0 box717_9

theorem part717 : Covered ⟨-60129542144, 56865366999, 0, -463856467968, -231928233984⟩ ⟨-55834574848, 71081708748, 14216341749, -231928233984, 0⟩ := box717_10

end C57a.Bloch
