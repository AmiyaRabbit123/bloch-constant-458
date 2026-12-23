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
public import Bloch.Tiles.T011
public import Bloch.Tiles.T014
public import Bloch.Tiles.T025
public import Bloch.Tiles.T027
public import Bloch.Tiles.T033
public import Bloch.Tiles.T042
public import Bloch.Tiles.T049
public import Bloch.Tiles.T050
public import Bloch.Tiles.T065

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 81 arcs.
private theorem box781_0 : Covered ⟨-68719476736, 85298050498, 14216341749, -115964116992, -115964116992⟩ ⟨-64424509440, 99514392248, 28432683499, 0, 0⟩ :=
  Cache.leaf 1978099369 (-230683113) [arc1024,arc12881,arc25108,arc25109,arc25110,arc25111,arc16358,arc25112,arc10563,arc3617,arc1730,arc1361,arc3571,arc4233,arc96,arc1125,arc1040,arc368,arc459,arc454,arc67,arc35,arc17,arc20,arc706,arc645,arc168,arc231,arc43,arc46,arc57,arc221,arc478,arc1898,arc557,arc258,arc476,arc751,arc947,arc276,arc703,arc293,arc137,arc198,arc445,arc268,arc619,arc991,arc713,arc1052,arc1195,arc1,arc3,arc51,arc359,arc740,arc1441,arc3239,arc1890,arc2489,arc3529,arc9894,arc5613,arc16159,arc19450,arc19198,arc25113,arc25114,arc25115,arc25116,arc25117,arc25118,arc25119,arc19451,arc19452,arc16157,arc16158,arc5734,arc683,arc1058,arc1008] (by decide +kernel)

theorem part781 : Covered ⟨-68719476736, 85298050498, 14216341749, -115964116992, -115964116992⟩ ⟨-64424509440, 99514392248, 28432683499, 0, 0⟩ := box781_0

end C57a.Bloch
