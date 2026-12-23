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
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T032
public import Bloch.Tiles.T035
public import Bloch.Tiles.T039
public import Bloch.Tiles.T045
public import Bloch.Tiles.T055

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 0 excluded, 266 arcs.
private theorem box406_0 : Covered ⟨-68719476736, 14216341749, 14216341749, -231928233984, 0⟩ ⟨-64424509440, 28432683499, 28432683499, -115964116992, 115964116992⟩ :=
  Cache.leaf 481893757 (-6621196390) [arc2098,arc1105,arc316,arc263,arc155,arc1533,arc399,arc735,arc139,arc1100,arc239,arc173,arc158,arc88,arc142,arc3267,arc131,arc64,arc85,arc191,arc645,arc62,arc434,arc592,arc141,arc31,arc86,arc3271,arc1871,arc554,arc100,arc60,arc405,arc509,arc251,arc295,arc304,arc265,arc315,arc347,arc303,arc377,arc440,arc463,arc561,arc613,arc2078,arc1366,arc2762,arc5965,arc37,arc122,arc21,arc89,arc120,arc268,arc619,arc1299,arc12,arc4,arc16,arc620,arc1468,arc51,arc320,arc845,arc1751,arc3432,arc6392,arc2323,arc21485,arc21486,arc12426,arc5846,arc3306,arc2192,arc8516,arc74,arc5454,arc127,arc209,arc53,arc79,arc2358,arc549,arc4486,arc2948,arc3476,arc3229,arc3596,arc3738,arc3958,arc4405,arc4280,arc4339,arc4582,arc4827,arc5071,arc5579,arc6534,arc6710,arc741,arc838,arc766] (by decide +kernel)

private theorem box406_1 : Covered ⟨-68719476736, 14216341749, 14216341749, -115964116992, 0⟩ ⟨-64424509440, 28432683499, 28432683499, 0, 115964116992⟩ :=
  Cache.leaf 481703890 (-6611395429) [arc1404,arc1923,arc3968,arc1882,arc735,arc296,arc106,arc1125,arc362,arc151,arc88,arc142,arc3267,arc5723,arc2222,arc770,arc706,arc811,arc360,arc1143,arc1709,arc1617,arc1811,arc86,arc3271,arc7348,arc5958,arc100,arc197,arc2111,arc7862,arc7131,arc2912,arc122,arc242,arc1420,arc270,arc192,arc625,arc1247,arc2286,arc1052,arc1195,arc1592,arc1750,arc51,arc290,arc5343,arc5846,arc4090,arc2192,arc8516,arc8163,arc5582,arc7866,arc2580,arc7880,arc7376,arc1570,arc932] (by decide +kernel)

private theorem box406_2 : Covered ⟨-68719476736, 14216341749, 14216341749, -231928233984, 0⟩ ⟨-64424509440, 28432683499, 28432683499, 0, 115964116992⟩ :=
  @joinChecked ⟨-68719476736, 14216341749, 14216341749, -231928233984, 0⟩ ⟨-64424509440, 28432683499, 28432683499, 0, 115964116992⟩ 3 (-115964116992) box406_0 box406_1

private theorem box406_3 : Covered ⟨-68719476736, 14216341749, 14216341749, -231928233984, 115964116992⟩ ⟨-64424509440, 28432683499, 28432683499, 0, 231928233984⟩ :=
  Cache.leaf 758057947 (-6256156713) [arc3354,arc263,arc155,arc1347,arc399,arc447,arc296,arc106,arc101,arc1112,arc158,arc88,arc249,arc650,arc99,arc64,arc104,arc364,arc2851,arc360,arc1143,arc1601,arc2914,arc2403,arc5966,arc403,arc709,arc2675,arc627,arc197,arc405,arc2464,arc6901,arc4828,arc5730,arc7396,arc6371,arc561,arc613,arc707,arc861,arc1000,arc1288,arc1505,arc1593,arc4144,arc2762,arc6223,arc2176,arc253,arc242,arc1420,arc736,arc1611,arc625,arc2427,arc5459,arc144,arc16,arc271,arc3,arc51,arc290,arc6560,arc10839,arc6222,arc6902,arc6903,arc6538,arc6904,arc6905,arc13690,arc15283,arc15284,arc12544,arc12545,arc15285,arc21487,arc11528,arc11524,arc7362,arc9266,arc17560,arc13691,arc17561,arc17562,arc13556,arc9782,arc10278,arc15286,arc10842,arc7363,arc5164,arc1053,arc1711,arc5582,arc277,arc2580,arc410,arc392,arc264,arc856] (by decide +kernel)

private theorem box406_4 : Covered ⟨-68719476736, 14216341749, 14216341749, -231928233984, 0⟩ ⟨-64424509440, 28432683499, 28432683499, 0, 231928233984⟩ :=
  @joinChecked ⟨-68719476736, 14216341749, 14216341749, -231928233984, 0⟩ ⟨-64424509440, 28432683499, 28432683499, 0, 231928233984⟩ 4 115964116992 box406_2 box406_3

theorem part406 : Covered ⟨-68719476736, 14216341749, 14216341749, -231928233984, 0⟩ ⟨-64424509440, 28432683499, 28432683499, 0, 231928233984⟩ := box406_4

end C57a.Bloch
