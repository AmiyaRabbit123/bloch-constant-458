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
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T025
public import Bloch.Tiles.T036

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 65 arcs.
private theorem box733_0 : Covered ⟨-60129542144, 56865366999, 14216341749, 0, -463856467968⟩ ⟨-55834574848, 71081708748, 28432683499, 463856467968, 463856467968⟩ :=
  Cache.leaf 858993459 (-1181116007) [arc1404,arc3697,arc2547,arc1646,arc3172,arc2764,arc2357,arc1499,arc84,arc368,arc748,arc454,arc67,arc583,arc1795,arc104,arc1470,arc857,arc1057,arc1233,arc1114,arc1411,arc2142,arc3694,arc3391,arc1316,arc2795,arc889,arc476,arc1479,arc6117,arc6414,arc2080,arc1353,arc13980,arc9743,arc3744,arc1602,arc2143,arc1153,arc976,arc1201,arc1849,arc1760,arc1297,arc2336,arc1699,arc3169,arc2768,arc897,arc51,arc290,arc825,arc1850,arc1675,arc2519,arc4292,arc3395,arc2993,arc1872,arc1710,arc4409,arc824,arc1430,arc1702] (by decide +kernel)

theorem part733 : Covered ⟨-60129542144, 56865366999, 14216341749, 0, -463856467968⟩ ⟨-55834574848, 71081708748, 28432683499, 463856467968, 463856467968⟩ := box733_0

end C57a.Bloch
