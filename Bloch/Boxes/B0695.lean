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
public import Bloch.Tiles.T014
public import Bloch.Tiles.T015
public import Bloch.Tiles.T031

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 67 arcs.
private theorem box695_0 : Covered ⟨-66571993088, 71081708748, 0, -144955146240, -57982058496⟩ ⟨-64424509440, 78189879623, 14216341749, -115964116992, 0⟩ :=
  Cache.leaf 1532110122 194271320 [arc2168,arc1874,arc865,arc1536,arc2343,arc642,arc254,arc50,arc139,arc468,arc239,arc362,arc151,arc138,arc117,arc67,arc35,arc17,arc20,arc2,arc645,arc370,arc231,arc200,arc212,arc57,arc221,arc826,arc203,arc233,arc245,arc476,arc751,arc1144,arc1353,arc276,arc37,arc293,arc137,arc186,arc120,arc192,arc331,arc322,arc713,arc4,arc1195,arc1,arc3,arc51,arc359,arc740,arc416,arc451,arc778,arc401,arc366,arc2010,arc1300,arc1488,arc3438,arc11963,arc5870,arc3015,arc2885,arc3437,arc5475] (by decide +kernel)

theorem part695 : Covered ⟨-66571993088, 71081708748, 0, -144955146240, -57982058496⟩ ⟨-64424509440, 78189879623, 14216341749, -115964116992, 0⟩ := box695_0

end C57a.Bloch
