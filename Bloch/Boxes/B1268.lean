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
public import Bloch.Tiles.T014
public import Bloch.Tiles.T015
public import Bloch.Tiles.T017
public import Bloch.Tiles.T027

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 62 arcs.
private theorem box1268_0 : Covered ⟨-47244640256, 170596100997, 28432683499, 231928233984, 0⟩ ⟨-42949672960, 199028784497, 56865366999, 463856467968, 231928233984⟩ :=
  Cache.leaf 1307696217 (-646220157) [arc664,arc697,arc466,arc2348,arc1576,arc2597,arc3470,arc1256,arc1037,arc84,arc98,arc748,arc3965,arc181,arc381,arc323,arc314,arc2779,arc2440,arc243,arc1343,arc1114,arc194,arc105,arc4191,arc1731,arc1316,arc472,arc6028,arc2152,arc10691,arc3722,arc804,arc283,arc1128,arc1377,arc976,arc1207,arc2014,arc6664,arc6845,arc2535,arc5666,arc1218,arc757,arc677,arc2821,arc629,arc400,arc661,arc1532,arc3187,arc631,arc2250,arc386,arc431,arc333,arc1006,arc1490,arc878,arc2062,arc6841] (by decide +kernel)

theorem part1268 : Covered ⟨-47244640256, 170596100997, 28432683499, 231928233984, 0⟩ ⟨-42949672960, 199028784497, 56865366999, 463856467968, 231928233984⟩ := box1268_0

end C57a.Bloch
