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
public import Bloch.Tiles.T012
public import Bloch.Tiles.T014
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021
public import Bloch.Tiles.T024
public import Bloch.Tiles.T027
public import Bloch.Tiles.T031
public import Bloch.Tiles.T038
public import Bloch.Tiles.T043
public import Bloch.Tiles.T052
public import Bloch.Tiles.T070

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 0 excluded, 120 arcs.
private theorem box1195_0 : Covered ⟨-17179869184, 0, 170596100997, -463856467968, -463856467968⟩ ⟨-8589934592, 56865366999, 227461467997, 463856467968, 463856467968⟩ :=
  Cache.leaf 94518253 (-677061877) [arc2974,arc1180,arc14696,arc8069,arc885,arc7195,arc3492,arc3444,arc12216,arc3833,arc1188,arc286,arc125,arc1245,arc305,arc336,arc585,arc477,arc9579,arc6478,arc6144,arc4109,arc1752,arc12143,arc1555,arc5420,arc2417,arc1748,arc7518,arc6643,arc7031,arc4189,arc12144,arc20123,arc1754,arc20124,arc10629,arc1205,arc16774,arc2975,arc1496,arc5649,arc2280,arc4640,arc1920,arc4187,arc1527,arc1067,arc1356,arc652,arc1163,arc1213,arc6033,arc3330,arc1659,arc16770,arc7203,arc10670,arc5414,arc7506] (by decide +kernel)

private theorem box1195_1 : Covered ⟨-8589934592, 0, 170596100997, -463856467968, -463856467968⟩ ⟨0, 56865366999, 227461467997, 463856467968, 463856467968⟩ :=
  Cache.leaf 62779537 (-174180600) [arc3721,arc1180,arc20125,arc26998,arc16627,arc1301,arc3492,arc3444,arc12216,arc3833,arc1188,arc286,arc125,arc1245,arc305,arc336,arc585,arc477,arc9579,arc6478,arc6144,arc4109,arc1752,arc12143,arc1555,arc539,arc2417,arc1748,arc7518,arc12218,arc7031,arc4189,arc20126,arc20123,arc1754,arc20124,arc10629,arc1205,arc16774,arc2975,arc26999,arc5649,arc14700,arc7781,arc1920,arc4187,arc8396,arc14701,arc27000,arc652,arc4642,arc1213,arc27001,arc6658,arc1659,arc16770,arc27002,arc27003,arc5414,arc27004] (by decide +kernel)

private theorem box1195_2 : Covered ⟨-17179869184, 0, 170596100997, -463856467968, -463856467968⟩ ⟨0, 56865366999, 227461467997, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-17179869184, 0, 170596100997, -463856467968, -463856467968⟩ ⟨0, 56865366999, 227461467997, 463856467968, 463856467968⟩ 0 (-8589934592) box1195_0 box1195_1

theorem part1195 : Covered ⟨-17179869184, 0, 170596100997, -463856467968, -463856467968⟩ ⟨0, 56865366999, 227461467997, 463856467968, 463856467968⟩ := box1195_2

end C57a.Bloch
