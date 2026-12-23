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
public import Bloch.Tiles.T011
public import Bloch.Tiles.T012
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
public import Bloch.Tiles.T025
public import Bloch.Tiles.T027
public import Bloch.Tiles.T031
public import Bloch.Tiles.T033
public import Bloch.Tiles.T036

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 0 excluded, 185 arcs.
private theorem box675_0 : Covered ⟨-66571993088, 71081708748, 0, -173946175488, -86973087744⟩ ⟨-64424509440, 74635794185, 14216341749, -144955146240, -57982058496⟩ :=
  Cache.leaf 1650126544 3106243629 [arc6597,arc9053,arc8302,arc9940,arc10482,arc10483,arc9050,arc9051,arc9052,arc8288,arc10460,arc9932,arc6974,arc7719,arc8289,arc12902,arc14199,arc11960,arc9946,arc7212,arc2337,arc2172,arc716,arc868,arc864,arc2245,arc1229,arc239,arc173,arc151,arc138,arc117,arc67,arc35,arc17,arc20,arc2,arc42,arc5,arc231,arc888,arc699,arc289,arc574,arc478,arc203,arc233,arc1670,arc879,arc1465,arc1176,arc12904,arc4621,arc1223,arc947,arc276,arc1092,arc293,arc357,arc186,arc120,arc673,arc331,arc322,arc12,arc4,arc1011,arc1,arc3,arc51,arc1514,arc614,arc416,arc451,arc2400,arc401,arc366,arc2010,arc1300,arc1488,arc3438,arc1566,arc3121,arc6596,arc11913,arc8285,arc8651,arc9026,arc7453,arc7454,arc7455,arc6010,arc6011,arc6151,arc5623,arc5894,arc5895,arc5499,arc5500,arc6012,arc6013,arc6277,arc6278,arc6145,arc6601,arc7207,arc6435,arc6780,arc6781,arc6782,arc6982,arc7462] (by decide +kernel)

private theorem box675_1 : Covered ⟨-66571993088, 74635794185, 0, -173946175488, -86973087744⟩ ⟨-64424509440, 78189879623, 14216341749, -144955146240, -57982058496⟩ :=
  Cache.leaf 1708643391 3191969820 [arc1024,arc2969,arc3178,arc2337,arc2172,arc716,arc868,arc864,arc2245,arc1229,arc239,arc173,arc151,arc138,arc117,arc67,arc35,arc17,arc20,arc2,arc42,arc5,arc231,arc888,arc699,arc289,arc574,arc478,arc203,arc233,arc1670,arc879,arc4274,arc1096,arc1190,arc1232,arc1176,arc1378,arc1469,arc1141,arc1244,arc1187,arc1223,arc947,arc276,arc1092,arc293,arc357,arc186,arc120,arc673,arc331,arc322,arc12,arc4,arc1011,arc1,arc3,arc51,arc359,arc614,arc416,arc451,arc2400,arc401,arc366,arc2010,arc1300,arc1488,arc3438,arc1566,arc1977,arc2747] (by decide +kernel)

private theorem box675_2 : Covered ⟨-66571993088, 71081708748, 0, -173946175488, -86973087744⟩ ⟨-64424509440, 78189879623, 14216341749, -144955146240, -57982058496⟩ :=
  @joinChecked ⟨-66571993088, 71081708748, 0, -173946175488, -86973087744⟩ ⟨-64424509440, 78189879623, 14216341749, -144955146240, -57982058496⟩ 1 74635794185 box675_0 box675_1

theorem part675 : Covered ⟨-66571993088, 71081708748, 0, -173946175488, -86973087744⟩ ⟨-64424509440, 78189879623, 14216341749, -144955146240, -57982058496⟩ := box675_2

end C57a.Bloch
