module

public import Bloch.Composition
public import Bloch.Tiles.T000
public import Bloch.Tiles.T001
public import Bloch.Tiles.T002
public import Bloch.Tiles.T003
public import Bloch.Tiles.T004
public import Bloch.Tiles.T005
public import Bloch.Tiles.T006
public import Bloch.Tiles.T008
public import Bloch.Tiles.T009
public import Bloch.Tiles.T010
public import Bloch.Tiles.T013
public import Bloch.Tiles.T014
public import Bloch.Tiles.T030
public import Bloch.Tiles.T036
public import Bloch.Tiles.T041
public import Bloch.Tiles.T042
public import Bloch.Tiles.T048
public import Bloch.Tiles.T065

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 78 arcs.
private theorem box792_0 : Covered ⟨-68719476736, 99514392248, 0, -115964116992, -115964116992⟩ ⟨-64424509440, 113730733998, 14216341749, 0, 0⟩ :=
  Cache.leaf 2140149828 682464621 [arc1309,arc4048,arc1277,arc2038,arc3571,arc5022,arc11855,arc657,arc1040,arc368,arc459,arc454,arc67,arc35,arc17,arc20,arc2,arc645,arc370,arc231,arc43,arc46,arc57,arc574,arc478,arc203,arc557,arc676,arc476,arc751,arc1144,arc1840,arc4051,arc1437,arc293,arc137,arc198,arc487,arc268,arc619,arc1247,arc713,arc1052,arc1195,arc1,arc3,arc51,arc359,arc740,arc1441,arc3239,arc5085,arc2489,arc3529,arc2678,arc5613,arc16159,arc25302,arc25303,arc25304,arc25305,arc25306,arc25307,arc25308,arc18736,arc16068,arc16069,arc16070,arc16071,arc16072,arc16073,arc13928,arc25309,arc25310,arc25311,arc824,arc1058,arc1008] (by decide +kernel)

theorem part792 : Covered ⟨-68719476736, 99514392248, 0, -115964116992, -115964116992⟩ ⟨-64424509440, 113730733998, 14216341749, 0, 0⟩ := box792_0

end C57a.Bloch
