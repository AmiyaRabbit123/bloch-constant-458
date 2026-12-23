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
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T028
public import Bloch.Tiles.T032
public import Bloch.Tiles.T039
public import Bloch.Tiles.T046
public import Bloch.Tiles.T047
public import Bloch.Tiles.T058

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 100 arcs.
private theorem box513_0 : Covered ⟨-68719476736, 42649025249, 0, -57982058496, -115964116992⟩ ⟨-64424509440, 56865366999, 14216341749, 0, 0⟩ :=
  Cache.leaf 1134001354 43642575 [arc10851,arc12439,arc7661,arc4492,arc7625,arc3433,arc2126,arc1125,arc362,arc151,arc138,arc117,arc67,arc35,arc2222,arc1130,arc706,arc442,arc444,arc231,arc43,arc46,arc57,arc221,arc201,arc82,arc56,arc889,arc1588,arc3086,arc2063,arc2011,arc1916,arc1725,arc1742,arc1743,arc1493,arc1535,arc1541,arc1349,arc1381,arc1422,arc1276,arc1286,arc1253,arc1141,arc1244,arc1187,arc1260,arc1367,arc1393,arc1489,arc1648,arc1744,arc1815,arc2024,arc2040,arc2215,arc2406,arc2470,arc2703,arc3275,arc3605,arc4601,arc18047,arc18048,arc22300,arc22301,arc5186,arc8255,arc1353,arc2198,arc3083,arc293,arc137,arc198,arc445,arc268,arc619,arc1247,arc8565,arc1052,arc4024,arc2401,arc897,arc3079,arc359,arc740,arc1441,arc3239,arc5085,arc15287,arc4848,arc2010,arc4351,arc7170,arc2652,arc2144,arc1430,arc1702] (by decide +kernel)

theorem part513 : Covered ⟨-68719476736, 42649025249, 0, -57982058496, -115964116992⟩ ⟨-64424509440, 56865366999, 14216341749, 0, 0⟩ := box513_0

end C57a.Bloch
