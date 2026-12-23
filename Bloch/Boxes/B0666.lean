module

public import Bloch.Composition
public import Bloch.Tiles.T000
public import Bloch.Tiles.T001
public import Bloch.Tiles.T002
public import Bloch.Tiles.T003
public import Bloch.Tiles.T004
public import Bloch.Tiles.T006
public import Bloch.Tiles.T007
public import Bloch.Tiles.T008
public import Bloch.Tiles.T009
public import Bloch.Tiles.T010
public import Bloch.Tiles.T011
public import Bloch.Tiles.T013
public import Bloch.Tiles.T017
public import Bloch.Tiles.T021
public import Bloch.Tiles.T025
public import Bloch.Tiles.T033
public import Bloch.Tiles.T036
public import Bloch.Tiles.T041
public import Bloch.Tiles.T048
public import Bloch.Tiles.T061

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 70 arcs.
private theorem box666_0 : Covered ⟨-68719476736, 71081708748, 0, -173946175488, -115964116992⟩ ⟨-64424509440, 78189879623, 14216341749, -144955146240, -86973087744⟩ :=
  Cache.leaf 1780132887 4528736010 [arc18596,arc14135,arc12878,arc15991,arc9935,arc4038,arc1375,arc716,arc1741,arc864,arc1798,arc3683,arc3390,arc2699,arc151,arc459,arc117,arc67,arc35,arc17,arc20,arc2,arc2551,arc5,arc231,arc888,arc899,arc289,arc574,arc478,arc203,arc233,arc676,arc879,arc1029,arc2822,arc1032,arc276,arc1092,arc848,arc357,arc186,arc4414,arc673,arc331,arc322,arc12,arc4,arc1011,arc1,arc3,arc51,arc609,arc614,arc416,arc451,arc3047,arc401,arc366,arc300,arc1300,arc5006,arc6751,arc1566,arc3121,arc4049,arc4298,arc8300,arc14167,arc23617] (by decide +kernel)

theorem part666 : Covered ⟨-68719476736, 71081708748, 0, -173946175488, -115964116992⟩ ⟨-64424509440, 78189879623, 14216341749, -144955146240, -86973087744⟩ := box666_0

end C57a.Bloch
