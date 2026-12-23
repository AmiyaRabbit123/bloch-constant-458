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
public import Bloch.Tiles.T019
public import Bloch.Tiles.T026
public import Bloch.Tiles.T038
public import Bloch.Tiles.T053

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 87 arcs.
private theorem box1287_0 : Covered ⟨-42949672960, 199028784497, 0, 231928233984, -115964116992⟩ ⟨-38654705664, 227461467997, 28432683499, 463856467968, 0⟩ :=
  Cache.leaf 1362626040 (-158213727) [arc2025,arc2482,arc466,arc2348,arc471,arc743,arc2092,arc7298,arc3545,arc4260,arc6856,arc2315,arc3066,arc4810,arc4462,arc5136,arc4652,arc20610,arc20611,arc20612,arc20613,arc3779,arc84,arc98,arc154,arc246,arc181,arc330,arc323,arc602,arc558,arc2091,arc3774,arc1343,arc1539,arc6224,arc105,arc147,arc1731,arc1049,arc472,arc474,arc4432,arc2242,arc14859,arc14860,arc610,arc283,arc1128,arc10107,arc3781,arc1201,arc457,arc327,arc6845,arc2294,arc5666,arc5667,arc1388,arc677,arc3053,arc1838,arc400,arc661,arc3418,arc5930,arc5137,arc5424,arc5932,arc3341,arc3726,arc4653,arc4386,arc3295,arc2030,arc3840,arc4732,arc631,arc1050,arc523,arc6674,arc333,arc1006,arc1133,arc4550,arc2062,arc534] (by decide +kernel)

theorem part1287 : Covered ⟨-42949672960, 199028784497, 0, 231928233984, -115964116992⟩ ⟨-38654705664, 227461467997, 28432683499, 463856467968, 0⟩ := box1287_0

end C57a.Bloch
