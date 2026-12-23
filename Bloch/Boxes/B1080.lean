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
public import Bloch.Tiles.T020
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
public import Bloch.Tiles.T029
public import Bloch.Tiles.T031
public import Bloch.Tiles.T034
public import Bloch.Tiles.T037
public import Bloch.Tiles.T038
public import Bloch.Tiles.T042
public import Bloch.Tiles.T043
public import Bloch.Tiles.T051
public import Bloch.Tiles.T052

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 1 excluded, 168 arcs.
private theorem box1080_0 : Covered ⟨-51539607552, 85298050498, 113730733998, -463856467968, -463856467968⟩ ⟨-42949672960, 113730733998, 142163417497, 0, -231928233984⟩ :=
  checkedPrune 66 (by decide +kernel)

private theorem box1080_1 : Covered ⟨-51539607552, 85298050498, 113730733998, -463856467968, -231928233984⟩ ⟨-47244640256, 113730733998, 142163417497, 0, 0⟩ :=
  Cache.leaf 1305464533 (-2767975446) [arc2974,arc6639,arc9132,arc14596,arc13103,arc13104,arc14491,arc11273,arc11274,arc12039,arc14368,arc16361,arc5282,arc1730,arc2058,arc693,arc690,arc54,arc96,arc496,arc329,arc452,arc983,arc3095,arc125,arc102,arc95,arc232,arc2,arc59,arc370,arc66,arc43,arc685,arc105,arc147,arc55,arc97,arc397,arc911,arc3503,arc4055,arc4866,arc3211,arc3541,arc4624,arc2831,arc2684,arc2524,arc2305,arc2363,arc2227,arc1900,arc1875,arc1863,arc1799,arc1772,arc1773,arc1695,arc1650,arc16565,arc14522,arc311,arc92,arc1036,arc703,arc1310,arc646,arc1020,arc981,arc1510,arc1186,arc813,arc1019,arc980,arc905,arc1167,arc5909,arc678,arc526,arc4429,arc9112,arc6459,arc2416,arc1733,arc1769,arc214,arc260,arc2162,arc464,arc140,arc935,arc1546,arc1763,arc134,arc132] (by decide +kernel)

private theorem box1080_2 : Covered ⟨-47244640256, 85298050498, 113730733998, -463856467968, -231928233984⟩ ⟨-42949672960, 113730733998, 142163417497, 0, 0⟩ :=
  Cache.leaf 1273692404 (-2510305483) [arc2974,arc555,arc3617,arc1730,arc406,arc690,arc956,arc96,arc496,arc329,arc452,arc983,arc3095,arc125,arc102,arc95,arc20,arc2,arc59,arc370,arc66,arc43,arc46,arc105,arc147,arc514,arc97,arc397,arc911,arc1487,arc311,arc92,arc1036,arc703,arc1310,arc646,arc1020,arc981,arc1510,arc1186,arc373,arc317,arc980,arc905,arc1167,arc5909,arc363,arc526,arc2660,arc5772,arc7967,arc9017,arc1292,arc948,arc14556,arc13130,arc16597,arc19852,arc6459,arc2416,arc1733,arc1769,arc8747,arc260,arc2162,arc464,arc6807,arc5903,arc1546,arc1763,arc9434,arc19978] (by decide +kernel)

private theorem box1080_3 : Covered ⟨-51539607552, 85298050498, 113730733998, -463856467968, -231928233984⟩ ⟨-42949672960, 113730733998, 142163417497, 0, 0⟩ :=
  @joinChecked ⟨-51539607552, 85298050498, 113730733998, -463856467968, -231928233984⟩ ⟨-42949672960, 113730733998, 142163417497, 0, 0⟩ 0 (-47244640256) box1080_1 box1080_2

private theorem box1080_4 : Covered ⟨-51539607552, 85298050498, 113730733998, -463856467968, -463856467968⟩ ⟨-42949672960, 113730733998, 142163417497, 0, 0⟩ :=
  @joinChecked ⟨-51539607552, 85298050498, 113730733998, -463856467968, -463856467968⟩ ⟨-42949672960, 113730733998, 142163417497, 0, 0⟩ 4 (-231928233984) box1080_0 box1080_3

theorem part1080 : Covered ⟨-51539607552, 85298050498, 113730733998, -463856467968, -463856467968⟩ ⟨-42949672960, 113730733998, 142163417497, 0, 0⟩ := box1080_4

end C57a.Bloch
