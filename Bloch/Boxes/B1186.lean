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
public import Bloch.Tiles.T010
public import Bloch.Tiles.T011
public import Bloch.Tiles.T013
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T024
public import Bloch.Tiles.T027
public import Bloch.Tiles.T034
public import Bloch.Tiles.T043
public import Bloch.Tiles.T052

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 94 arcs.
private theorem box1186_0 : Covered ⟨-34359738368, 0, 199028784497, -463856467968, 231928233984⟩ ⟨-30064771072, 28432683499, 227461467997, 0, 463856467968⟩ :=
  Cache.leaf (-126583439) (-1894470723) [arc388,arc1180,arc786,arc2936,arc3094,arc6168,arc3987,arc5301,arc6644,arc4446,arc3369,arc890,arc1554,arc13218,arc106,arc211,arc107,arc510,arc88,arc291,arc10628,arc2148,arc1431,arc336,arc2492,arc477,arc9579,arc7197,arc2041,arc1606,arc2838,arc659,arc688,arc637,arc6297,arc16667,arc4452,arc1748,arc622,arc206,arc143,arc641,arc7524,arc207,arc498,arc8377,arc1099,arc1239,arc5042,arc2690,arc1151,arc2734,arc537,arc1311,arc1123,arc16661,arc3995,arc3996,arc2642,arc2863,arc2899,arc2643,arc2713,arc6310,arc2864,arc2865,arc2866,arc2691,arc2475,arc2513,arc2312,arc2292,arc2267,arc2089,arc2281,arc2418,arc2494,arc20093,arc8760,arc6651,arc1547,arc1067,arc1356,arc3131,arc1677,arc797,arc763,arc634,arc1091,arc2008,arc410,arc8373,arc163,arc108] (by decide +kernel)

theorem part1186 : Covered ⟨-34359738368, 0, 199028784497, -463856467968, 231928233984⟩ ⟨-30064771072, 28432683499, 227461467997, 0, 463856467968⟩ := box1186_0

end C57a.Bloch
