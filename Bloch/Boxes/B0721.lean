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
public import Bloch.Tiles.T013
public import Bloch.Tiles.T017
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 60 arcs.
private theorem box721_0 : Covered ⟨-60129542144, 56865366999, 0, -115964116992, -231928233984⟩ ⟨-55834574848, 71081708748, 14216341749, 0, 0⟩ :=
  Cache.leaf 1104793392 16920641 [arc7937,arc7687,arc1277,arc5099,arc3571,arc5022,arc8214,arc7700,arc1792,arc368,arc3956,arc383,arc67,arc35,arc17,arc1130,arc706,arc645,arc370,arc231,arc43,arc46,arc57,arc221,arc201,arc82,arc56,arc889,arc476,arc751,arc947,arc6762,arc3083,arc293,arc137,arc186,arc445,arc673,arc331,arc2959,arc2631,arc4930,arc1989,arc1068,arc897,arc3079,arc359,arc740,arc1441,arc3239,arc5085,arc5010,arc4848,arc2678,arc4214,arc2794,arc2581,arc3237,arc1058,arc2071] (by decide +kernel)

theorem part721 : Covered ⟨-60129542144, 56865366999, 0, -115964116992, -231928233984⟩ ⟨-55834574848, 71081708748, 14216341749, 0, 0⟩ := box721_0

end C57a.Bloch
