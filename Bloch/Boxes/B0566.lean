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
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T026
public import Bloch.Tiles.T040
public import Bloch.Tiles.T041
public import Bloch.Tiles.T047

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 66 arcs.
private theorem box566_0 : Covered ⟨-68719476736, 14216341749, 56865366999, 0, -463856467968⟩ ⟨-64424509440, 28432683499, 71081708748, 463856467968, 463856467968⟩ :=
  Cache.leaf 429496729 (-4617089843) [arc1404,arc10298,arc560,arc8626,arc6378,arc224,arc113,arc54,arc96,arc213,arc84,arc368,arc748,arc383,arc185,arc3397,arc1795,arc4284,arc6725,arc6539,arc3166,arc849,arc3807,arc2635,arc262,arc63,arc55,arc97,arc6913,arc248,arc4156,arc3485,arc2579,arc10299,arc15838,arc8166,arc2176,arc5167,arc1153,arc976,arc1201,arc3206,arc3610,arc4605,arc1561,arc1699,arc8181,arc2768,arc897,arc528,arc290,arc1738,arc4923,arc5863,arc3426,arc3204,arc4589,arc7669,arc6707,arc3379,arc626,arc15365,arc18336,arc18337,arc548,arc1289] (by decide +kernel)

theorem part566 : Covered ⟨-68719476736, 14216341749, 56865366999, 0, -463856467968⟩ ⟨-64424509440, 28432683499, 71081708748, 463856467968, 463856467968⟩ := box566_0

end C57a.Bloch
