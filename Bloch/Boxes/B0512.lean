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
public import Bloch.Tiles.T019
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T027
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T033
public import Bloch.Tiles.T036
public import Bloch.Tiles.T040
public import Bloch.Tiles.T047
public import Bloch.Tiles.T058

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 0 excluded, 264 arcs.
private theorem box512_0 : Covered ⟨-68719476736, 42649025249, 0, -86973087744, -115964116992⟩ ⟨-64424509440, 49757196124, 14216341749, -57982058496, 0⟩ :=
  Cache.leaf 1038891948 (-30860194) [arc15631,arc15632,arc15633,arc15634,arc15635,arc18049,arc22294,arc15636,arc15637,arc15638,arc15639,arc15640,arc15641,arc15642,arc15643,arc18060,arc18061,arc18062,arc18063,arc18064,arc18065,arc18066,arc18067,arc18068,arc15652,arc22295,arc18069,arc22296,arc7688,arc4352,arc3743,arc2880,arc1798,arc468,arc1125,arc362,arc151,arc138,arc117,arc67,arc35,arc2222,arc1130,arc706,arc645,arc370,arc231,arc200,arc46,arc57,arc221,arc826,arc82,arc56,arc889,arc476,arc751,arc1144,arc1353,arc2198,arc3083,arc293,arc137,arc186,arc120,arc268,arc331,arc1299,arc713,arc1052,arc4024,arc2401,arc897,arc3079,arc3477,arc614,arc416,arc451,arc778,arc671,arc4848,arc2010,arc1300,arc7170,arc15653,arc18070,arc13928,arc15654,arc15655,arc15656,arc15657,arc15658,arc13929,arc13930,arc15659,arc15660,arc15661,arc15662,arc15663,arc13931,arc13932,arc13933,arc13934,arc15664,arc12728,arc13935,arc13936,arc11028,arc12729,arc12730,arc9838,arc9839,arc9840,arc9841,arc10337,arc10338,arc10980,arc13937,arc12731,arc15665,arc9843,arc9361,arc7925,arc8245,arc8246,arc8606,arc8607,arc8953,arc8954,arc8955,arc8608,arc7931,arc8247,arc8248,arc5874,arc6753,arc5606,arc5993,arc5994,arc5875,arc5995,arc6126,arc6254,arc6127,arc6577,arc6405,arc7179,arc7180,arc6578,arc6943,arc7689,arc7690,arc7691,arc7936,arc8257,arc8258,arc8259,arc22297,arc22298,arc22299] (by decide +kernel)

private theorem box512_1 : Covered ⟨-68719476736, 49757196124, 0, -86973087744, -115964116992⟩ ⟨-64424509440, 56865366999, 14216341749, -57982058496, 0⟩ :=
  Cache.leaf 1134953754 (-118699247) [arc7937,arc7687,arc4352,arc3743,arc2880,arc139,arc468,arc1125,arc362,arc151,arc138,arc117,arc67,arc35,arc17,arc1130,arc706,arc645,arc370,arc231,arc200,arc46,arc57,arc221,arc826,arc82,arc56,arc889,arc1588,arc7427,arc2338,arc2431,arc2361,arc2063,arc2011,arc1916,arc1725,arc1742,arc1743,arc1493,arc1535,arc1541,arc1349,arc1381,arc1422,arc1276,arc1286,arc1253,arc1141,arc1244,arc1187,arc1260,arc1367,arc1393,arc1489,arc1648,arc1744,arc1815,arc2024,arc2040,arc2215,arc2406,arc2470,arc2703,arc3275,arc3605,arc4601,arc6258,arc7182,arc11027,arc11801,arc5186,arc5608,arc10374,arc1353,arc2198,arc1437,arc293,arc137,arc186,arc120,arc268,arc331,arc1299,arc713,arc1052,arc4024,arc2401,arc897,arc3079,arc359,arc740,arc1441,arc451,arc778,arc671,arc4848,arc2010,arc1300,arc7170,arc2652,arc2144,arc1430,arc2071] (by decide +kernel)

private theorem box512_2 : Covered ⟨-68719476736, 42649025249, 0, -86973087744, -115964116992⟩ ⟨-64424509440, 56865366999, 14216341749, -57982058496, 0⟩ :=
  @joinChecked ⟨-68719476736, 42649025249, 0, -86973087744, -115964116992⟩ ⟨-64424509440, 56865366999, 14216341749, -57982058496, 0⟩ 1 49757196124 box512_0 box512_1

theorem part512 : Covered ⟨-68719476736, 42649025249, 0, -86973087744, -115964116992⟩ ⟨-64424509440, 56865366999, 14216341749, -57982058496, 0⟩ := box512_2

end C57a.Bloch
