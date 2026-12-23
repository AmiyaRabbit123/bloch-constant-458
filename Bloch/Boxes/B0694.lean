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
public import Bloch.Tiles.T013
public import Bloch.Tiles.T014
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T027
public import Bloch.Tiles.T030
public import Bloch.Tiles.T031
public import Bloch.Tiles.T033
public import Bloch.Tiles.T061

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 0 excluded, 319 arcs.
private theorem box694_0 : Covered ⟨-68719476736, 71081708748, 0, -130459631616, -57982058496⟩ ⟨-66571993088, 78189879623, 14216341749, -115964116992, -28991029248⟩ :=
  Cache.leaf 1590717885 469242017 [arc1309,arc938,arc642,arc254,arc3276,arc139,arc468,arc239,arc362,arc151,arc138,arc117,arc67,arc35,arc17,arc20,arc2,arc645,arc370,arc231,arc200,arc46,arc57,arc221,arc478,arc203,arc233,arc245,arc1588,arc3086,arc5092,arc1725,arc1742,arc1743,arc1493,arc1535,arc1541,arc1349,arc1381,arc1422,arc1276,arc1286,arc1253,arc1141,arc1244,arc1187,arc1260,arc1367,arc1393,arc1489,arc1648,arc1744,arc1815,arc2024,arc2040,arc2215,arc2406,arc2470,arc2703,arc6944,arc4600,arc4039,arc2923,arc276,arc1437,arc293,arc137,arc186,arc120,arc192,arc331,arc322,arc713,arc1052,arc1195,arc1592,arc3,arc51,arc359,arc740,arc416,arc451,arc778,arc401,arc366,arc2010,arc1300,arc1369,arc871,arc6123,arc11791,arc12722,arc9378,arc12921,arc4103,arc1008] (by decide +kernel)

private theorem box694_1 : Covered ⟨-68719476736, 71081708748, 0, -130459631616, -28991029248⟩ ⟨-66571993088, 74635794185, 14216341749, -115964116992, 0⟩ :=
  Cache.leaf 1549128638 460417015 [arc7456,arc9053,arc8302,arc4529,arc9050,arc9051,arc9052,arc8288,arc10460,arc9932,arc6974,arc7719,arc8289,arc7457,arc9037,arc9933,arc7458,arc8290,arc9038,arc7720,arc8656,arc9059,arc9467,arc9468,arc9949,arc9469,arc9470,arc9471,arc8308,arc8670,arc8671,arc8672,arc8673,arc8674,arc7216,arc23692,arc23693,arc23694,arc23695,arc9046,arc642,arc254,arc50,arc139,arc468,arc239,arc173,arc151,arc138,arc117,arc185,arc35,arc17,arc20,arc706,arc645,arc370,arc231,arc200,arc212,arc57,arc221,arc826,arc203,arc233,arc245,arc476,arc751,arc1144,arc1353,arc276,arc37,arc293,arc137,arc186,arc120,arc192,arc1005,arc322,arc713,arc1052,arc1195,arc1592,arc3,arc51,arc359,arc740,arc416,arc451,arc778,arc401,arc366,arc2007,arc1300,arc1369,arc871,arc2614,arc3015,arc5874,arc8613,arc6404,arc6752,arc6942,arc5606,arc5993,arc5994,arc5875,arc5995,arc6126,arc6254,arc6127,arc6577,arc6405,arc5476,arc5184,arc5876,arc6146,arc5890,arc5622,arc5503,arc5199,arc6776,arc6976,arc6977,arc7985,arc9041,arc8658] (by decide +kernel)

private theorem box694_2 : Covered ⟨-68719476736, 74635794185, 0, -130459631616, -28991029248⟩ ⟨-66571993088, 78189879623, 14216341749, -115964116992, 0⟩ :=
  Cache.leaf 1609275415 377264606 [arc1024,arc865,arc1536,arc2343,arc642,arc254,arc50,arc139,arc468,arc239,arc173,arc151,arc138,arc117,arc185,arc35,arc17,arc20,arc706,arc645,arc370,arc231,arc200,arc212,arc57,arc221,arc826,arc203,arc233,arc245,arc1588,arc3086,arc5092,arc1725,arc1742,arc1743,arc1493,arc1535,arc1541,arc1349,arc1381,arc1422,arc1276,arc1286,arc1253,arc1141,arc1244,arc1187,arc1260,arc1367,arc1393,arc1489,arc1648,arc1744,arc1815,arc2024,arc2040,arc2215,arc2406,arc2470,arc2703,arc3275,arc3605,arc4601,arc11964,arc2080,arc1353,arc276,arc37,arc293,arc137,arc186,arc120,arc192,arc1005,arc322,arc713,arc1052,arc1195,arc1,arc3,arc51,arc359,arc740,arc416,arc451,arc778,arc401,arc366,arc2007,arc1300,arc1369,arc871,arc2614,arc1430,arc1008] (by decide +kernel)

private theorem box694_3 : Covered ⟨-68719476736, 71081708748, 0, -130459631616, -28991029248⟩ ⟨-66571993088, 78189879623, 14216341749, -115964116992, 0⟩ :=
  @joinChecked ⟨-68719476736, 71081708748, 0, -130459631616, -28991029248⟩ ⟨-66571993088, 78189879623, 14216341749, -115964116992, 0⟩ 1 74635794185 box694_1 box694_2

private theorem box694_4 : Covered ⟨-68719476736, 71081708748, 0, -130459631616, -57982058496⟩ ⟨-66571993088, 78189879623, 14216341749, -115964116992, 0⟩ :=
  @joinChecked ⟨-68719476736, 71081708748, 0, -130459631616, -57982058496⟩ ⟨-66571993088, 78189879623, 14216341749, -115964116992, 0⟩ 4 (-28991029248) box694_0 box694_3

theorem part694 : Covered ⟨-68719476736, 71081708748, 0, -130459631616, -57982058496⟩ ⟨-66571993088, 78189879623, 14216341749, -115964116992, 0⟩ := box694_4

end C57a.Bloch
