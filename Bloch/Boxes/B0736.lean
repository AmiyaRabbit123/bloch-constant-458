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
public import Bloch.Tiles.T011
public import Bloch.Tiles.T013
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T030
public import Bloch.Tiles.T033
public import Bloch.Tiles.T042
public import Bloch.Tiles.T049

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 65 arcs.
private theorem box736_0 : Covered ⟨-60129542144, 71081708748, 0, 0, -463856467968⟩ ⟨-55834574848, 85298050498, 14216341749, 463856467968, 463856467968⟩ :=
  Cache.leaf 1073741824 (-429496729) [arc12799,arc3697,arc8558,arc2130,arc1646,arc9076,arc2764,arc2357,arc1499,arc1792,arc368,arc6764,arc454,arc67,arc583,arc1795,arc104,arc2606,arc857,arc4532,arc1233,arc1114,arc1411,arc2142,arc6951,arc3391,arc16227,arc19115,arc889,arc476,arc1479,arc6117,arc6414,arc2080,arc1353,arc11842,arc3744,arc1602,arc2143,arc1153,arc976,arc1201,arc1849,arc1760,arc1297,arc2336,arc1699,arc6989,arc2768,arc897,arc51,arc290,arc825,arc661,arc1675,arc2519,arc3698,arc5096,arc2993,arc1872,arc1710,arc4409,arc824,arc1430,arc1702] (by decide +kernel)

theorem part736 : Covered ⟨-60129542144, 71081708748, 0, 0, -463856467968⟩ ⟨-55834574848, 85298050498, 14216341749, 463856467968, 463856467968⟩ := box736_0

end C57a.Bloch
