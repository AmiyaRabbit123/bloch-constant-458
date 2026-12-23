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
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T027
public import Bloch.Tiles.T030
public import Bloch.Tiles.T032
public import Bloch.Tiles.T036
public import Bloch.Tiles.T040
public import Bloch.Tiles.T041
public import Bloch.Tiles.T045
public import Bloch.Tiles.T063

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 1 excluded, 200 arcs.
private theorem box741_0 : Covered ⟨-68719476736, 56865366999, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 42649025249, 115964116992, 0⟩ :=
  Cache.leaf 1442772727 (-415045419) [arc5251,arc11638,arc11639,arc13998,arc15782,arc2038,arc1676,arc54,arc96,arc1499,arc84,arc98,arc459,arc454,arc67,arc3425,arc3727,arc314,arc706,arc442,arc444,arc66,arc43,arc46,arc4831,arc2546,arc5858,arc1898,arc76,arc2825,arc10385,arc6111,arc6242,arc751,arc7659,arc2198,arc1074,arc810,arc137,arc1020,arc445,arc1849,arc1760,arc1297,arc1019,arc1699,arc3169,arc2949,arc7908,arc3079,arc359,arc740,arc1441,arc3239,arc5085,arc3698,arc6733,arc2993,arc1872,arc9881,arc24376,arc24377,arc24378,arc24379,arc15783,arc24380,arc15784,arc626,arc683,arc2855,arc3709] (by decide +kernel)

private theorem box741_1 : Covered ⟨-68719476736, 56865366999, 28432683499, 0, 0⟩ ⟨-64424509440, 71081708748, 42649025249, 115964116992, 463856467968⟩ :=
  Cache.leaf 1238311881 (-3510459894) [arc664,arc2457,arc2129,arc1646,arc190,arc54,arc680,arc101,arc656,arc1661,arc748,arc117,arc185,arc216,arc208,arc4996,arc1470,arc857,arc1057,arc1233,arc1114,arc1411,arc1811,arc63,arc55,arc97,arc2675,arc889,arc5963,arc7171,arc9264,arc7422,arc10273,arc3744,arc2176,arc253,arc242,arc1420,arc487,arc2743,arc625,arc1247,arc713,arc1052,arc1195,arc1592,arc1750,arc51,arc290,arc400,arc1850,arc1675,arc3426,arc6282,arc3529,arc1935,arc4351,arc3859,arc2335,arc1768,arc1628,arc1396] (by decide +kernel)

private theorem box741_2 : Covered ⟨-68719476736, 56865366999, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 42649025249, 115964116992, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 56865366999, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 42649025249, 115964116992, 463856467968⟩ 4 0 box741_0 box741_1

private theorem box741_3 : Covered ⟨-68719476736, 56865366999, 28432683499, 115964116992, -463856467968⟩ ⟨-64424509440, 71081708748, 42649025249, 231928233984, 463856467968⟩ :=
  Cache.leaf 858993459 (-2362232013) [arc1404,arc3697,arc2129,arc1646,arc3172,arc54,arc96,arc213,arc84,arc368,arc748,arc454,arc185,arc6101,arc1795,arc4284,arc1470,arc1160,arc1057,arc1233,arc1114,arc1411,arc262,arc63,arc55,arc111,arc76,arc7869,arc6111,arc24381,arc9080,arc6387,arc9328,arc15382,arc12480,arc24382,arc15838,arc3744,arc1602,arc1761,arc1153,arc976,arc1201,arc1849,arc1760,arc1297,arc1019,arc1699,arc4281,arc17662,arc7372,arc3053,arc290,arc2195,arc661,arc1675,arc2519,arc4292,arc3395,arc3045,arc1872,arc9881,arc11834,arc626,arc824,arc15369,arc1289] (by decide +kernel)

private theorem box741_4 : Covered ⟨-68719476736, 56865366999, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 42649025249, 231928233984, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 56865366999, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 42649025249, 231928233984, 463856467968⟩ 3 115964116992 box741_2 box741_3

private theorem box741_5 : Covered ⟨-68719476736, 56865366999, 28432683499, 231928233984, -463856467968⟩ ⟨-64424509440, 71081708748, 42649025249, 463856467968, 463856467968⟩ :=
  checkedPrune 52 (by decide +kernel)

private theorem box741_6 : Covered ⟨-68719476736, 56865366999, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 42649025249, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 56865366999, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 42649025249, 463856467968, 463856467968⟩ 3 231928233984 box741_4 box741_5

theorem part741 : Covered ⟨-68719476736, 56865366999, 28432683499, 0, -463856467968⟩ ⟨-64424509440, 71081708748, 42649025249, 463856467968, 463856467968⟩ := box741_6

end C57a.Bloch
