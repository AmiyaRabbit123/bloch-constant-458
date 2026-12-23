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
public import Bloch.Tiles.T009
public import Bloch.Tiles.T011
public import Bloch.Tiles.T012
public import Bloch.Tiles.T013
public import Bloch.Tiles.T014
public import Bloch.Tiles.T015
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T019
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T027
public import Bloch.Tiles.T029
public import Bloch.Tiles.T030
public import Bloch.Tiles.T031
public import Bloch.Tiles.T033
public import Bloch.Tiles.T036
public import Bloch.Tiles.T037
public import Bloch.Tiles.T041
public import Bloch.Tiles.T042
public import Bloch.Tiles.T048
public import Bloch.Tiles.T050
public import Bloch.Tiles.T065

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 1 excluded, 279 arcs.
private theorem box788_0 : Covered ⟨-68719476736, 99514392248, 0, -231928233984, -115964116992⟩ ⟨-64424509440, 113730733998, 14216341749, -202937204736, -57982058496⟩ :=
  checkedPrune 48 (by decide +kernel)

private theorem box788_1 : Covered ⟨-68719476736, 99514392248, 0, -202937204736, -115964116992⟩ ⟨-64424509440, 113730733998, 14216341749, -173946175488, -57982058496⟩ :=
  Cache.leaf 2131879588 3634237752 [arc1024,arc865,arc1375,arc716,arc868,arc864,arc23,arc11948,arc19266,arc19267,arc19268,arc13007,arc13008,arc13009,arc14347,arc14348,arc14349,arc25203,arc25204,arc25205,arc25206,arc25207,arc19269,arc19270,arc19271,arc19272,arc19273,arc19274,arc19275,arc19276,arc19277,arc19278,arc25208,arc25209,arc452,arc154,arc246,arc726,arc35,arc17,arc20,arc2,arc42,arc5,arc165,arc888,arc699,arc289,arc574,arc478,arc203,arc233,arc676,arc5025,arc13040,arc5111,arc5200,arc4782,arc4431,arc4433,arc4617,arc4434,arc4370,arc4435,arc4436,arc4618,arc4619,arc4530,arc4437,arc4371,arc4438,arc4620,arc4707,arc5114,arc5376,arc5505,arc6017,arc6439,arc7224,arc9086,arc11203,arc6615,arc2307,arc1585,arc276,arc1092,arc293,arc137,arc186,arc120,arc10,arc331,arc356,arc603,arc4,arc45,arc1,arc3,arc51,arc359,arc614,arc3177,arc451,arc272,arc401,arc7477,arc3656,arc2228,arc1369,arc871,arc1566,arc1977,arc1008] (by decide +kernel)

private theorem box788_2 : Covered ⟨-68719476736, 99514392248, 0, -231928233984, -115964116992⟩ ⟨-64424509440, 113730733998, 14216341749, -173946175488, -57982058496⟩ :=
  @joinChecked ⟨-68719476736, 99514392248, 0, -231928233984, -115964116992⟩ ⟨-64424509440, 113730733998, 14216341749, -173946175488, -57982058496⟩ 3 (-202937204736) box788_0 box788_1

private theorem box788_3 : Covered ⟨-68719476736, 99514392248, 0, -173946175488, -115964116992⟩ ⟨-64424509440, 113730733998, 14216341749, -144955146240, -57982058496⟩ :=
  Cache.leaf 2288824334 2857867557 [arc1309,arc1536,arc2172,arc716,arc1741,arc864,arc10537,arc19472,arc468,arc239,arc329,arc452,arc154,arc246,arc726,arc35,arc17,arc20,arc2,arc42,arc5,arc231,arc888,arc899,arc289,arc574,arc478,arc203,arc233,arc676,arc5025,arc9960,arc16399,arc4434,arc4370,arc4435,arc4436,arc4618,arc4619,arc4530,arc4437,arc4371,arc4438,arc4620,arc4707,arc8710,arc3364,arc1585,arc276,arc1092,arc293,arc137,arc186,arc120,arc673,arc331,arc356,arc603,arc4,arc45,arc1,arc3,arc51,arc359,arc740,arc416,arc451,arc2021,arc401,arc7477,arc1715,arc2228,arc1369,arc9475,arc9977,arc14399,arc14400,arc16417,arc13859,arc13860,arc15942,arc15943,arc11814,arc14145,arc14146,arc18722,arc11138,arc1058,arc1008] (by decide +kernel)

private theorem box788_4 : Covered ⟨-68719476736, 99514392248, 0, -144955146240, -115964116992⟩ ⟨-64424509440, 113730733998, 14216341749, -115964116992, -57982058496⟩ :=
  Cache.leaf 2293360920 2406415137 [arc1309,arc25210,arc716,arc1741,arc19332,arc25211,arc19473,arc25212,arc25213,arc25214,arc25215,arc25216,arc16280,arc19474,arc25217,arc19309,arc10538,arc11173,arc14364,arc239,arc329,arc368,arc154,arc246,arc67,arc35,arc17,arc20,arc2,arc42,arc5,arc231,arc888,arc899,arc1477,arc574,arc478,arc203,arc557,arc676,arc5779,arc9960,arc16399,arc1141,arc1244,arc1187,arc1223,arc947,arc276,arc1437,arc293,arc137,arc186,arc120,arc673,arc331,arc356,arc12,arc4,arc45,arc1,arc3,arc51,arc359,arc740,arc416,arc451,arc2021,arc2489,arc2162,arc1715,arc2228,arc1369,arc2652,arc824,arc1058,arc1008] (by decide +kernel)

private theorem box788_5 : Covered ⟨-68719476736, 99514392248, 0, -173946175488, -115964116992⟩ ⟨-64424509440, 113730733998, 14216341749, -115964116992, -57982058496⟩ :=
  @joinChecked ⟨-68719476736, 99514392248, 0, -173946175488, -115964116992⟩ ⟨-64424509440, 113730733998, 14216341749, -115964116992, -57982058496⟩ 3 (-144955146240) box788_3 box788_4

private theorem box788_6 : Covered ⟨-68719476736, 99514392248, 0, -231928233984, -115964116992⟩ ⟨-64424509440, 113730733998, 14216341749, -115964116992, -57982058496⟩ :=
  @joinChecked ⟨-68719476736, 99514392248, 0, -231928233984, -115964116992⟩ ⟨-64424509440, 113730733998, 14216341749, -115964116992, -57982058496⟩ 3 (-173946175488) box788_2 box788_5

theorem part788 : Covered ⟨-68719476736, 99514392248, 0, -231928233984, -115964116992⟩ ⟨-64424509440, 113730733998, 14216341749, -115964116992, -57982058496⟩ := box788_6

end C57a.Bloch
