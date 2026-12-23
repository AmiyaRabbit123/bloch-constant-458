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
public import Bloch.Tiles.T012
public import Bloch.Tiles.T013
public import Bloch.Tiles.T014
public import Bloch.Tiles.T015
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T024
public import Bloch.Tiles.T027
public import Bloch.Tiles.T029
public import Bloch.Tiles.T033
public import Bloch.Tiles.T041
public import Bloch.Tiles.T049
public import Bloch.Tiles.T050

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 4 covered, 0 excluded, 324 arcs.
private theorem box761_0 : Covered ⟨-66571993088, 85298050498, 0, -173946175488, -57982058496⟩ ⟨-64424509440, 88852135935, 14216341749, -159450660864, -28991029248⟩ :=
  Cache.leaf 1783241861 1130815218 [arc1309,arc938,arc642,arc254,arc3276,arc2245,arc468,arc239,arc173,arc151,arc138,arc117,arc67,arc35,arc17,arc20,arc2,arc42,arc5,arc231,arc200,arc212,arc289,arc574,arc478,arc203,arc233,arc676,arc2662,arc11163,arc7924,arc5092,arc6945,arc3604,arc5753,arc4104,arc4621,arc3603,arc1973,arc1144,arc1840,arc276,arc37,arc293,arc137,arc186,arc120,arc268,arc331,arc322,arc12,arc4,arc16,arc1,arc3,arc51,arc359,arc614,arc416,arc451,arc778,arc401,arc366,arc855,arc873,arc4050,arc871,arc2614,arc3015,arc2885,arc1008] (by decide +kernel)

private theorem box761_1 : Covered ⟨-66571993088, 85298050498, 0, -173946175488, -28991029248⟩ ⟨-64424509440, 88852135935, 14216341749, -159450660864, 0⟩ :=
  Cache.leaf 1780470930 1033876880 [arc2168,arc1874,arc865,arc1536,arc2343,arc642,arc254,arc50,arc139,arc468,arc239,arc173,arc151,arc138,arc117,arc67,arc35,arc17,arc20,arc2,arc42,arc62,arc165,arc200,arc212,arc57,arc574,arc858,arc203,arc233,arc676,arc1126,arc4859,arc8019,arc19183,arc1725,arc1742,arc1743,arc1493,arc1535,arc1541,arc1349,arc1381,arc1422,arc1276,arc1286,arc1253,arc1141,arc1244,arc1187,arc1260,arc1367,arc1393,arc3360,arc1973,arc1144,arc1840,arc276,arc37,arc293,arc137,arc186,arc120,arc192,arc0,arc322,arc12,arc4,arc16,arc1,arc3,arc51,arc359,arc740,arc416,arc451,arc778,arc401,arc366,arc855,arc873,arc1263,arc1324,arc995,arc1278,arc8307,arc16062,arc19326,arc5607,arc6128,arc5476,arc5184,arc6783,arc3648] (by decide +kernel)

private theorem box761_2 : Covered ⟨-66571993088, 85298050498, 0, -173946175488, -57982058496⟩ ⟨-64424509440, 88852135935, 14216341749, -159450660864, 0⟩ :=
  @joinChecked ⟨-66571993088, 85298050498, 0, -173946175488, -57982058496⟩ ⟨-64424509440, 88852135935, 14216341749, -159450660864, 0⟩ 4 (-28991029248) box761_0 box761_1

private theorem box761_3 : Covered ⟨-66571993088, 85298050498, 0, -159450660864, -57982058496⟩ ⟨-64424509440, 88852135935, 14216341749, -144955146240, 0⟩ :=
  Cache.leaf 1783241861 1130815218 [arc1024,arc865,arc1536,arc2343,arc642,arc254,arc50,arc139,arc468,arc239,arc173,arc151,arc138,arc117,arc67,arc35,arc17,arc20,arc2,arc42,arc62,arc165,arc200,arc212,arc57,arc574,arc858,arc203,arc233,arc676,arc476,arc751,arc1144,arc1840,arc276,arc37,arc293,arc137,arc186,arc120,arc268,arc331,arc322,arc12,arc4,arc16,arc1,arc3,arc51,arc359,arc740,arc416,arc451,arc778,arc401,arc366,arc855,arc2228,arc4050,arc871,arc2144,arc1430,arc1008] (by decide +kernel)

private theorem box761_4 : Covered ⟨-66571993088, 85298050498, 0, -173946175488, -57982058496⟩ ⟨-64424509440, 88852135935, 14216341749, -144955146240, 0⟩ :=
  @joinChecked ⟨-66571993088, 85298050498, 0, -173946175488, -57982058496⟩ ⟨-64424509440, 88852135935, 14216341749, -144955146240, 0⟩ 3 (-159450660864) box761_2 box761_3

private theorem box761_5 : Covered ⟨-66571993088, 88852135935, 0, -173946175488, -57982058496⟩ ⟨-64424509440, 92406221373, 14216341749, -144955146240, 0⟩ :=
  Cache.leaf 1851183596 1236528850 [arc1024,arc865,arc1536,arc2343,arc642,arc254,arc3276,arc139,arc468,arc239,arc173,arc151,arc138,arc117,arc67,arc35,arc17,arc20,arc2,arc42,arc62,arc165,arc200,arc212,arc1477,arc574,arc858,arc203,arc233,arc676,arc1126,arc11163,arc8681,arc10502,arc13015,arc2063,arc2011,arc1916,arc1725,arc1742,arc1743,arc1493,arc1535,arc1541,arc1349,arc1381,arc1422,arc1276,arc1286,arc1253,arc1141,arc1244,arc1187,arc1260,arc1367,arc1393,arc1489,arc1648,arc1744,arc1815,arc2024,arc2040,arc2215,arc9473,arc3274,arc4039,arc1840,arc276,arc37,arc293,arc137,arc186,arc120,arc268,arc331,arc322,arc12,arc4,arc16,arc1,arc3,arc51,arc359,arc740,arc416,arc451,arc778,arc401,arc366,arc855,arc2228,arc4050,arc871,arc995,arc1430,arc1008] (by decide +kernel)

private theorem box761_6 : Covered ⟨-66571993088, 85298050498, 0, -173946175488, -57982058496⟩ ⟨-64424509440, 92406221373, 14216341749, -144955146240, 0⟩ :=
  @joinChecked ⟨-66571993088, 85298050498, 0, -173946175488, -57982058496⟩ ⟨-64424509440, 92406221373, 14216341749, -144955146240, 0⟩ 1 88852135935 box761_4 box761_5

theorem part761 : Covered ⟨-66571993088, 85298050498, 0, -173946175488, -57982058496⟩ ⟨-64424509440, 92406221373, 14216341749, -144955146240, 0⟩ := box761_6

end C57a.Bloch
