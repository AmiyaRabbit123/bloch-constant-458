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
public import Bloch.Tiles.T014
public import Bloch.Tiles.T019

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 72 arcs.
private theorem box1302_0 : Covered ⟨-38654705664, 199028784497, 0, 0, 0⟩ ⟨-36507222016, 213245126247, 28432683499, 231928233984, 231928233984⟩ :=
  Cache.leaf 1438889642 (-159183747) [arc1686,arc285,arc977,arc1439,arc471,arc743,arc919,arc2371,arc2315,arc3066,arc3941,arc4261,arc5678,arc3780,arc2045,arc1009,arc452,arc983,arc454,arc181,arc330,arc4455,arc182,arc345,arc215,arc243,arc1129,arc443,arc3889,arc57,arc221,arc1731,arc1049,arc1149,arc474,arc635,arc1537,arc3364,arc1093,arc610,arc283,arc577,arc1377,arc198,arc487,arc457,arc327,arc1071,arc418,arc169,arc267,arc582,arc738,arc371,arc170,arc390,arc1735,arc1532,arc2536,arc2420,arc4650,arc1639,arc631,arc1050,arc523,arc7297,arc2104,arc340,arc495,arc2472,arc321,arc534] (by decide +kernel)

theorem part1302 : Covered ⟨-38654705664, 199028784497, 0, 0, 0⟩ ⟨-36507222016, 213245126247, 28432683499, 231928233984, 231928233984⟩ := box1302_0

end C57a.Bloch
