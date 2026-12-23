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
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T020
public import Bloch.Tiles.T030

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 103 arcs.
private theorem box720_0 : Covered ⟨-60129542144, 56865366999, 0, -173946175488, -231928233984⟩ ⟨-55834574848, 71081708748, 14216341749, -115964116992, 0⟩ :=
  Cache.leaf 1205903880 697452914 [arc7937,arc7687,arc4352,arc3743,arc50,arc1798,arc468,arc2002,arc2548,arc875,arc3956,arc383,arc67,arc35,arc17,arc20,arc2,arc42,arc62,arc231,arc200,arc212,arc57,arc574,arc478,arc203,arc233,arc7177,arc4846,arc7424,arc4692,arc4769,arc4419,arc3868,arc3646,arc3647,arc3488,arc3400,arc3238,arc2723,arc2658,arc2604,arc2338,arc2431,arc2361,arc2063,arc2011,arc1916,arc6945,arc2214,arc1276,arc1286,arc1253,arc1141,arc1244,arc1187,arc1260,arc1367,arc1393,arc1489,arc1648,arc1744,arc1815,arc2024,arc2040,arc2215,arc2406,arc2470,arc2703,arc6944,arc4600,arc4039,arc1353,arc276,arc1437,arc293,arc137,arc186,arc4414,arc673,arc331,arc161,arc12,arc1848,arc1989,arc1068,arc531,arc528,arc290,arc614,arc416,arc451,arc778,arc401,arc1113,arc300,arc11808,arc2794,arc2581,arc3237,arc4852,arc2885,arc2071] (by decide +kernel)

theorem part720 : Covered ⟨-60129542144, 56865366999, 0, -173946175488, -231928233984⟩ ⟨-55834574848, 71081708748, 14216341749, -115964116992, 0⟩ := box720_0

end C57a.Bloch
