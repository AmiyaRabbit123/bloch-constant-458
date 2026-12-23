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
public import Bloch.Tiles.T014
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T027
public import Bloch.Tiles.T031
public import Bloch.Tiles.T041
public import Bloch.Tiles.T046
public import Bloch.Tiles.T048
public import Bloch.Tiles.T061

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 4 covered, 0 excluded, 324 arcs.
private theorem box682_0 : Covered ⟨-65498251264, 74635794185, 0, -173946175488, -57982058496⟩ ⟨-64424509440, 78189879623, 14216341749, -159450660864, -28991029248⟩ :=
  Cache.leaf 1519615970 391781324 [arc1024,arc865,arc938,arc642,arc254,arc50,arc139,arc468,arc239,arc173,arc151,arc138,arc117,arc67,arc35,arc17,arc20,arc2,arc42,arc5,arc231,arc200,arc212,arc57,arc221,arc478,arc203,arc233,arc245,arc1588,arc3086,arc3910,arc3604,arc5753,arc4104,arc4621,arc5879,arc3360,arc1973,arc3274,arc4039,arc2923,arc276,arc37,arc293,arc137,arc186,arc120,arc268,arc331,arc322,arc12,arc4,arc16,arc1,arc3,arc51,arc359,arc614,arc416,arc451,arc778,arc401,arc366,arc855,arc1300,arc1488,arc3438,arc11963,arc18702,arc18041,arc18703,arc16042,arc18704,arc5874,arc6753,arc3437,arc1612] (by decide +kernel)

private theorem box682_1 : Covered ⟨-65498251264, 74635794185, 0, -173946175488, -28991029248⟩ ⟨-64424509440, 76412836904, 14216341749, -166698418176, 0⟩ :=
  Cache.leaf 1509856980 460723388 [arc10371,arc10372,arc8302,arc4529,arc1874,arc865,arc1536,arc2343,arc642,arc254,arc50,arc139,arc8,arc239,arc173,arc158,arc138,arc117,arc67,arc35,arc17,arc20,arc2,arc42,arc62,arc165,arc200,arc212,arc57,arc221,arc826,arc203,arc233,arc245,arc476,arc751,arc1144,arc1353,arc276,arc37,arc293,arc137,arc186,arc120,arc192,arc0,arc322,arc12,arc4,arc16,arc1,arc3,arc51,arc359,arc740,arc416,arc451,arc778,arc401,arc366,arc855,arc873,arc1263,arc1324,arc995,arc4531,arc18696,arc23647,arc6404,arc6752,arc6942,arc5606,arc5993,arc5994,arc5875,arc5995,arc6126,arc6254,arc6127,arc6577,arc6405,arc7179,arc7180,arc6578,arc6943,arc7689,arc7690,arc7691,arc7936,arc8257,arc8258,arc8259,arc9380,arc9869,arc9870] (by decide +kernel)

private theorem box682_2 : Covered ⟨-65498251264, 76412836904, 0, -173946175488, -28991029248⟩ ⟨-64424509440, 78189879623, 14216341749, -166698418176, 0⟩ :=
  Cache.leaf 1530754480 388442735 [arc5008,arc865,arc938,arc642,arc254,arc50,arc139,arc8,arc239,arc173,arc158,arc138,arc117,arc67,arc35,arc17,arc20,arc2,arc42,arc62,arc165,arc200,arc212,arc57,arc221,arc826,arc203,arc233,arc245,arc2662,arc1572,arc1493,arc9379,arc1349,arc1381,arc1422,arc1276,arc1286,arc1253,arc1141,arc1244,arc1187,arc1260,arc1367,arc1393,arc1489,arc1648,arc1744,arc1815,arc2024,arc2040,arc2215,arc2406,arc2470,arc2703,arc6944,arc4600,arc2080,arc1353,arc276,arc37,arc293,arc137,arc186,arc120,arc192,arc0,arc322,arc12,arc4,arc16,arc1,arc3,arc51,arc359,arc740,arc416,arc451,arc778,arc401,arc366,arc855,arc873,arc1263,arc1324,arc995,arc1430,arc2071] (by decide +kernel)

private theorem box682_3 : Covered ⟨-65498251264, 74635794185, 0, -173946175488, -28991029248⟩ ⟨-64424509440, 78189879623, 14216341749, -166698418176, 0⟩ :=
  @joinChecked ⟨-65498251264, 74635794185, 0, -173946175488, -28991029248⟩ ⟨-64424509440, 78189879623, 14216341749, -166698418176, 0⟩ 1 76412836904 box682_1 box682_2

private theorem box682_4 : Covered ⟨-65498251264, 74635794185, 0, -166698418176, -28991029248⟩ ⟨-64424509440, 78189879623, 14216341749, -159450660864, 0⟩ :=
  Cache.leaf 1519616241 391781913 [arc5008,arc865,arc938,arc642,arc254,arc50,arc139,arc468,arc239,arc173,arc158,arc138,arc117,arc67,arc35,arc17,arc20,arc2,arc42,arc62,arc165,arc200,arc212,arc57,arc221,arc826,arc203,arc233,arc245,arc476,arc1479,arc1223,arc1144,arc1353,arc276,arc37,arc293,arc137,arc186,arc120,arc192,arc331,arc322,arc12,arc4,arc16,arc1,arc3,arc51,arc359,arc740,arc416,arc451,arc778,arc401,arc366,arc855,arc873,arc1263,arc1324,arc995,arc1430,arc2071] (by decide +kernel)

private theorem box682_5 : Covered ⟨-65498251264, 74635794185, 0, -173946175488, -28991029248⟩ ⟨-64424509440, 78189879623, 14216341749, -159450660864, 0⟩ :=
  @joinChecked ⟨-65498251264, 74635794185, 0, -173946175488, -28991029248⟩ ⟨-64424509440, 78189879623, 14216341749, -159450660864, 0⟩ 3 (-166698418176) box682_3 box682_4

private theorem box682_6 : Covered ⟨-65498251264, 74635794185, 0, -173946175488, -57982058496⟩ ⟨-64424509440, 78189879623, 14216341749, -159450660864, 0⟩ :=
  @joinChecked ⟨-65498251264, 74635794185, 0, -173946175488, -57982058496⟩ ⟨-64424509440, 78189879623, 14216341749, -159450660864, 0⟩ 4 (-28991029248) box682_0 box682_5

theorem part682 : Covered ⟨-65498251264, 74635794185, 0, -173946175488, -57982058496⟩ ⟨-64424509440, 78189879623, 14216341749, -159450660864, 0⟩ := box682_6

end C57a.Bloch
