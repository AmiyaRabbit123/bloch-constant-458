module

public import Bloch.Composition
public import Bloch.Tiles.T000
public import Bloch.Tiles.T001
public import Bloch.Tiles.T002
public import Bloch.Tiles.T003
public import Bloch.Tiles.T004
public import Bloch.Tiles.T006
public import Bloch.Tiles.T008
public import Bloch.Tiles.T009
public import Bloch.Tiles.T010
public import Bloch.Tiles.T011
public import Bloch.Tiles.T012
public import Bloch.Tiles.T013
public import Bloch.Tiles.T017
public import Bloch.Tiles.T019
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T026
public import Bloch.Tiles.T033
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

-- 1 covered, 0 excluded, 60 arcs.
private theorem box1348_0 : Covered ⟨-17179869184, 170596100997, 0, -463856467968, -463856467968⟩ ⟨0, 227461467997, 56865366999, 463856467968, 463856467968⟩ :=
  Cache.leaf 554621770 (-44989714) [arc6844,arc285,arc1567,arc570,arc1312,arc743,arc13410,arc13147,arc8805,arc20663,arc10013,arc20664,arc28361,arc3186,arc4455,arc28362,arc345,arc7535,arc17087,arc14875,arc8803,arc3889,arc8114,arc4607,arc1471,arc1316,arc1149,arc1746,arc3922,arc20297,arc4948,arc804,arc5285,arc8715,arc20683,arc3781,arc12793,arc20685,arc28363,arc28364,arc317,arc169,arc267,arc1167,arc1597,arc28365,arc8090,arc14877,arc1636,arc1532,arc1252,arc1050,arc523,arc1698,arc8100,arc20676,arc495,arc1763,arc2368,arc3334] (by decide +kernel)

theorem part1348 : Covered ⟨-17179869184, 170596100997, 0, -463856467968, -463856467968⟩ ⟨0, 227461467997, 56865366999, 463856467968, 463856467968⟩ := box1348_0

end C57a.Bloch
