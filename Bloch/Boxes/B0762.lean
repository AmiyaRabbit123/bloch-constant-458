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
public import Bloch.Tiles.T010
public import Bloch.Tiles.T012
public import Bloch.Tiles.T013
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T027
public import Bloch.Tiles.T033
public import Bloch.Tiles.T042

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 99 arcs.
private theorem box762_0 : Covered ⟨-68719476736, 85298050498, 0, -144955146240, -57982058496⟩ ⟨-64424509440, 92406221373, 14216341749, -115964116992, 0⟩ :=
  Cache.leaf 1871057675 806714571 [arc1024,arc865,arc4706,arc4941,arc8676,arc7218,arc8326,arc8699,arc6991,arc8700,arc16353,arc10547,arc5021,arc4942,arc1361,arc3276,arc139,arc468,arc239,arc362,arc151,arc138,arc117,arc67,arc35,arc17,arc20,arc2,arc42,arc62,arc231,arc200,arc212,arc57,arc574,arc478,arc203,arc233,arc676,arc2662,arc3086,arc5092,arc1725,arc1742,arc1743,arc1493,arc1535,arc1541,arc1349,arc1381,arc1422,arc1276,arc1286,arc1253,arc1141,arc1244,arc1187,arc1260,arc1367,arc1393,arc1489,arc1648,arc1744,arc1815,arc7176,arc4926,arc3274,arc4039,arc1840,arc276,arc37,arc293,arc137,arc186,arc120,arc192,arc331,arc322,arc12,arc4,arc16,arc1,arc3,arc51,arc359,arc740,arc1441,arc451,arc778,arc401,arc366,arc1715,arc2228,arc1369,arc871,arc6604,arc13016,arc1058,arc1008] (by decide +kernel)

theorem part762 : Covered ⟨-68719476736, 85298050498, 0, -144955146240, -57982058496⟩ ⟨-64424509440, 92406221373, 14216341749, -115964116992, 0⟩ := box762_0

end C57a.Bloch
