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
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T027
public import Bloch.Tiles.T028
public import Bloch.Tiles.T031
public import Bloch.Tiles.T038
public import Bloch.Tiles.T044
public import Bloch.Tiles.T052
public import Bloch.Tiles.T074

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 2 excluded, 194 arcs.
private theorem box1390_0 : Covered ⟨-42949672960, 142163417497, 113730733998, -463856467968, -463856467968⟩ ⟨-34359738368, 170596100997, 142163417497, 0, -231928233984⟩ :=
  checkedPrune 70 (by decide +kernel)

private theorem box1390_1 : Covered ⟨-42949672960, 142163417497, 113730733998, -463856467968, -231928233984⟩ ⟨-34359738368, 170596100997, 142163417497, 0, -115964116992⟩ :=
  checkedPrune 70 (by decide +kernel)

private theorem box1390_2 : Covered ⟨-42949672960, 142163417497, 113730733998, -463856467968, -115964116992⟩ ⟨-38654705664, 170596100997, 142163417497, 0, 0⟩ :=
  Cache.leaf 1399435282 (-1619429985) [arc910,arc1389,arc1277,arc6023,arc16983,arc10677,arc7792,arc7545,arc6669,arc6320,arc7287,arc5807,arc6670,arc7546,arc7049,arc8086,arc8087,arc7046,arc8085,arc8415,arc7283,arc7548,arc9619,arc8084,arc8414,arc12261,arc6666,arc4645,arc17124,arc96,arc496,arc329,arc452,arc983,arc246,arc125,arc102,arc95,arc182,arc5517,arc59,arc168,arc231,arc43,arc46,arc105,arc147,arc294,arc571,arc76,arc911,arc2395,arc2831,arc3248,arc3498,arc2473,arc2749,arc3366,arc2218,arc2413,arc2367,arc1806,arc1954,arc2028,arc2973,arc3184,arc3253,arc3254,arc3371,arc28461,arc28462,arc8037,arc92,arc22,arc703,arc293,arc646,arc186,arc10769,arc1072,arc1186,arc373,arc317,arc169,arc136,arc1167,arc1597,arc678,arc461,arc1785,arc2416,arc2559,arc1975,arc4193,arc507,arc260,arc1716,arc464,arc422,arc935,arc1546,arc1293,arc1755,arc28463] (by decide +kernel)

private theorem box1390_3 : Covered ⟨-38654705664, 142163417497, 113730733998, -463856467968, -115964116992⟩ ⟨-34359738368, 170596100997, 142163417497, 0, 0⟩ :=
  Cache.leaf 1275828646 (-1453968658) [arc910,arc1389,arc586,arc6800,arc2311,arc2347,arc2754,arc2439,arc881,arc496,arc329,arc452,arc983,arc3095,arc125,arc102,arc95,arc182,arc5517,arc59,arc168,arc231,arc43,arc46,arc105,arc147,arc294,arc571,arc1094,arc911,arc1487,arc837,arc92,arc22,arc703,arc293,arc646,arc186,arc981,arc1072,arc1186,arc373,arc317,arc169,arc905,arc1167,arc1597,arc678,arc461,arc14900,arc28464,arc28465,arc28466,arc10028,arc19988,arc10024,arc7496,arc7242,arc7005,arc6026,arc6164,arc7243,arc7244,arc6163,arc6461,arc6463,arc6294,arc5296,arc4792,arc4627,arc4715,arc4375,arc4307,arc4117,arc4054,arc4247,arc4248,arc5289,arc7799,arc4193,arc507,arc260,arc1716,arc464,arc422,arc7003,arc1546,arc1293,arc2368,arc2186] (by decide +kernel)

private theorem box1390_4 : Covered ⟨-42949672960, 142163417497, 113730733998, -463856467968, -115964116992⟩ ⟨-34359738368, 170596100997, 142163417497, 0, 0⟩ :=
  @joinChecked ⟨-42949672960, 142163417497, 113730733998, -463856467968, -115964116992⟩ ⟨-34359738368, 170596100997, 142163417497, 0, 0⟩ 0 (-38654705664) box1390_2 box1390_3

private theorem box1390_5 : Covered ⟨-42949672960, 142163417497, 113730733998, -463856467968, -231928233984⟩ ⟨-34359738368, 170596100997, 142163417497, 0, 0⟩ :=
  @joinChecked ⟨-42949672960, 142163417497, 113730733998, -463856467968, -231928233984⟩ ⟨-34359738368, 170596100997, 142163417497, 0, 0⟩ 4 (-115964116992) box1390_1 box1390_4

private theorem box1390_6 : Covered ⟨-42949672960, 142163417497, 113730733998, -463856467968, -463856467968⟩ ⟨-34359738368, 170596100997, 142163417497, 0, 0⟩ :=
  @joinChecked ⟨-42949672960, 142163417497, 113730733998, -463856467968, -463856467968⟩ ⟨-34359738368, 170596100997, 142163417497, 0, 0⟩ 4 (-231928233984) box1390_0 box1390_5

theorem part1390 : Covered ⟨-42949672960, 142163417497, 113730733998, -463856467968, -463856467968⟩ ⟨-34359738368, 170596100997, 142163417497, 0, 0⟩ := box1390_6

end C57a.Bloch
