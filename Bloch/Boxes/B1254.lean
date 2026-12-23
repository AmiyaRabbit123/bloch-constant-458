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
public import Bloch.Tiles.T010
public import Bloch.Tiles.T011
public import Bloch.Tiles.T012
public import Bloch.Tiles.T013
public import Bloch.Tiles.T014
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021
public import Bloch.Tiles.T023
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T029
public import Bloch.Tiles.T034
public import Bloch.Tiles.T038
public import Bloch.Tiles.T044
public import Bloch.Tiles.T052
public import Bloch.Tiles.T053
public import Bloch.Tiles.T073

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 2 excluded, 208 arcs.
private theorem box1254_0 : Covered ⟨-51539607552, 170596100997, 0, -463856467968, -463856467968⟩ ⟨-42949672960, 199028784497, 28432683499, -231928233984, 463856467968⟩ :=
  checkedPrune 69 (by decide +kernel)

private theorem box1254_1 : Covered ⟨-51539607552, 170596100997, 0, -231928233984, -463856467968⟩ ⟨-42949672960, 199028784497, 28432683499, 0, 0⟩ :=
  Cache.leaf 1951119023 (-190341161) [arc6844,arc285,arc1277,arc2836,arc9097,arc1371,arc1507,arc3974,arc1009,arc452,arc983,arc246,arc726,arc5804,arc4455,arc182,arc345,arc7791,arc62,arc231,arc200,arc46,arc57,arc574,arc478,arc203,arc557,arc474,arc6671,arc13353,arc14842,arc14843,arc8400,arc6995,arc6619,arc7233,arc6159,arc5510,arc5206,arc4536,arc4713,arc4441,arc4374,arc1028,arc1016,arc939,arc949,arc874,arc771,arc782,arc772,arc722,arc681,arc682,arc684,arc695,arc714,arc750,arc799,arc925,arc917,arc1139,arc1473,arc1762,arc2366,arc2829,arc3878,arc17025,arc9607,arc6660,arc2707,arc594,arc37,arc122,arc137,arc186,arc445,arc5023,arc651,arc490,arc317,arc169,arc267,arc582,arc1597,arc5536,arc461,arc390,arc828,arc1545,arc1697,arc14761,arc13278,arc3885,arc3367,arc984,arc422,arc340,arc495,arc2596,arc321,arc534] (by decide +kernel)

private theorem box1254_2 : Covered ⟨-51539607552, 170596100997, 0, -231928233984, 0⟩ ⟨-42949672960, 199028784497, 28432683499, 0, 231928233984⟩ :=
  Cache.leaf 1919584362 (-365336720) [arc6844,arc285,arc977,arc859,arc1576,arc4259,arc6839,arc6317,arc8410,arc10113,arc20211,arc28114,arc28115,arc28116,arc16939,arc20549,arc3338,arc1330,arc1009,arc452,arc983,arc2830,arc8403,arc3186,arc4455,arc182,arc345,arc819,arc243,arc434,arc443,arc212,arc57,arc221,arc826,arc203,arc233,arc258,arc2279,arc9100,arc20175,arc5206,arc4536,arc4713,arc4441,arc4374,arc1028,arc1016,arc939,arc949,arc874,arc771,arc782,arc772,arc722,arc681,arc682,arc684,arc695,arc714,arc750,arc799,arc925,arc917,arc1139,arc1473,arc1762,arc2366,arc2829,arc3878,arc4623,arc5534,arc8075,arc11396,arc1093,arc594,arc37,arc253,arc242,arc198,arc120,arc192,arc331,arc412,arc273,arc169,arc267,arc582,arc1597,arc188,arc170,arc390,arc828,arc2778,arc1955,arc1697,arc2736,arc5221,arc4539,arc3935,arc6444,arc340,arc495,arc995,arc321,arc534] (by decide +kernel)

private theorem box1254_3 : Covered ⟨-51539607552, 170596100997, 0, -231928233984, 231928233984⟩ ⟨-42949672960, 199028784497, 28432683499, 0, 463856467968⟩ :=
  checkedPrune 68 (by decide +kernel)

private theorem box1254_4 : Covered ⟨-51539607552, 170596100997, 0, -231928233984, 0⟩ ⟨-42949672960, 199028784497, 28432683499, 0, 463856467968⟩ :=
  @joinChecked ⟨-51539607552, 170596100997, 0, -231928233984, 0⟩ ⟨-42949672960, 199028784497, 28432683499, 0, 463856467968⟩ 4 231928233984 box1254_2 box1254_3

private theorem box1254_5 : Covered ⟨-51539607552, 170596100997, 0, -231928233984, -463856467968⟩ ⟨-42949672960, 199028784497, 28432683499, 0, 463856467968⟩ :=
  @joinChecked ⟨-51539607552, 170596100997, 0, -231928233984, -463856467968⟩ ⟨-42949672960, 199028784497, 28432683499, 0, 463856467968⟩ 4 0 box1254_1 box1254_4

private theorem box1254_6 : Covered ⟨-51539607552, 170596100997, 0, -463856467968, -463856467968⟩ ⟨-42949672960, 199028784497, 28432683499, 0, 463856467968⟩ :=
  @joinChecked ⟨-51539607552, 170596100997, 0, -463856467968, -463856467968⟩ ⟨-42949672960, 199028784497, 28432683499, 0, 463856467968⟩ 3 (-231928233984) box1254_0 box1254_5

theorem part1254 : Covered ⟨-51539607552, 170596100997, 0, -463856467968, -463856467968⟩ ⟨-42949672960, 199028784497, 28432683499, 0, 463856467968⟩ := box1254_6

end C57a.Bloch
