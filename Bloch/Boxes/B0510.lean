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
public import Bloch.Tiles.T018
public import Bloch.Tiles.T020
public import Bloch.Tiles.T021
public import Bloch.Tiles.T026
public import Bloch.Tiles.T030
public import Bloch.Tiles.T033
public import Bloch.Tiles.T036
public import Bloch.Tiles.T040

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 0 excluded, 157 arcs.
private theorem box510_0 : Covered ⟨-66571993088, 42649025249, 0, -115964116992, -115964116992⟩ ⟨-64424509440, 49757196124, 14216341749, -86973087744, -57982058496⟩ :=
  Cache.leaf 975858929 197925516 [arc5756,arc4997,arc642,arc4492,arc864,arc1798,arc468,arc239,arc362,arc151,arc138,arc383,arc67,arc35,arc17,arc1130,arc706,arc645,arc370,arc231,arc200,arc46,arc57,arc221,arc478,arc203,arc56,arc889,arc1588,arc1572,arc1479,arc1223,arc1144,arc2923,arc2198,arc3083,arc1310,arc646,arc186,arc120,arc268,arc331,arc991,arc713,arc1052,arc4024,arc2401,arc897,arc1720,arc1514,arc614,arc416,arc1913,arc724,arc671,arc4848,arc2010,arc1300,arc1488,arc15647,arc12724,arc6123,arc5870,arc3015,arc2885,arc2071] (by decide +kernel)

private theorem box510_1 : Covered ⟨-66571993088, 42649025249, 0, -115964116992, -57982058496⟩ ⟨-64424509440, 49757196124, 14216341749, -86973087744, 0⟩ :=
  Cache.leaf 982312708 186909188 [arc12725,arc15648,arc15630,arc11795,arc8256,arc7688,arc4352,arc3743,arc50,arc1798,arc468,arc239,arc173,arc151,arc138,arc117,arc67,arc35,arc2222,arc1130,arc706,arc645,arc370,arc231,arc200,arc212,arc57,arc221,arc826,arc82,arc56,arc889,arc1588,arc1572,arc3604,arc1349,arc1381,arc1422,arc1276,arc1286,arc1253,arc1141,arc1244,arc1187,arc1260,arc1367,arc1393,arc1489,arc1648,arc1744,arc1815,arc2024,arc2040,arc2215,arc2406,arc2470,arc2703,arc6944,arc4600,arc4039,arc1353,arc7685,arc3083,arc293,arc137,arc186,arc120,arc268,arc1005,arc1299,arc713,arc1052,arc1195,arc1592,arc1750,arc1720,arc3477,arc614,arc416,arc451,arc778,arc671,arc366,arc2010,arc1300,arc1488,arc3438,arc2144,arc1430,arc13923,arc10295] (by decide +kernel)

private theorem box510_2 : Covered ⟨-66571993088, 42649025249, 0, -115964116992, -115964116992⟩ ⟨-64424509440, 49757196124, 14216341749, -86973087744, 0⟩ :=
  @joinChecked ⟨-66571993088, 42649025249, 0, -115964116992, -115964116992⟩ ⟨-64424509440, 49757196124, 14216341749, -86973087744, 0⟩ 4 (-57982058496) box510_0 box510_1

theorem part510 : Covered ⟨-66571993088, 42649025249, 0, -115964116992, -115964116992⟩ ⟨-64424509440, 49757196124, 14216341749, -86973087744, 0⟩ := box510_2

end C57a.Bloch
