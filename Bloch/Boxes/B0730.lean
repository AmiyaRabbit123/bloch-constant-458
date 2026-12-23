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
public import Bloch.Tiles.T014
public import Bloch.Tiles.T018
public import Bloch.Tiles.T020

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 70 arcs.
private theorem box730_0 : Covered ⟨-60129542144, 56865366999, 14216341749, -173946175488, -231928233984⟩ ⟨-55834574848, 71081708748, 28432683499, -115964116992, 0⟩ :=
  Cache.leaf 1113752322 (-646719109) [arc7937,arc5009,arc1277,arc3743,arc2880,arc139,arc468,arc2002,arc2548,arc368,arc459,arc383,arc67,arc35,arc17,arc20,arc2,arc645,arc370,arc231,arc200,arc212,arc57,arc221,arc201,arc203,arc56,arc4937,arc4846,arc5754,arc7175,arc3086,arc3910,arc2214,arc2961,arc3603,arc1973,arc3274,arc4039,arc3570,arc276,arc703,arc293,arc646,arc186,arc445,arc673,arc1262,arc161,arc12,arc1848,arc1989,arc1068,arc531,arc528,arc290,arc2632,arc416,arc451,arc778,arc401,arc1113,arc300,arc1115,arc2794,arc2581,arc3237,arc4852,arc2885,arc2071] (by decide +kernel)

theorem part730 : Covered ⟨-60129542144, 56865366999, 14216341749, -173946175488, -231928233984⟩ ⟨-55834574848, 71081708748, 28432683499, -115964116992, 0⟩ := box730_0

end C57a.Bloch
