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
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T028
public import Bloch.Tiles.T029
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

-- 4 covered, 0 excluded, 350 arcs.
private theorem box285_0 : Covered ⟨-68719476736, 0, 14216341749, -231928233984, 0⟩ ⟨-64424509440, 14216341749, 28432683499, -115964116992, 57982058496⟩ :=
  Cache.leaf 236894586 (-6921647633) [arc789,arc2671,arc1105,arc316,arc263,arc38,arc1896,arc3743,arc735,arc139,arc1100,arc239,arc173,arc158,arc88,arc4278,arc26,arc131,arc64,arc85,arc191,arc442,arc370,arc541,arc592,arc141,arc31,arc72,arc3271,arc7348,arc5958,arc100,arc197,arc30,arc7862,arc7131,arc2912,arc122,arc21,arc89,arc120,arc268,arc619,arc1247,arc12,arc4,arc16,arc620,arc1468,arc528,arc1328,arc44,arc3268,arc3306,arc2192,arc671,arc74,arc5454,arc127,arc209,arc53,arc382,arc130,arc4486,arc2948,arc3476,arc3229,arc3596,arc3738,arc3958,arc4405,arc4280,arc4339,arc4582,arc4827,arc5071,arc5579,arc670,arc644,arc741,arc838,arc766] (by decide +kernel)

private theorem box285_1 : Covered ⟨-68719476736, 0, 14216341749, -231928233984, 57982058496⟩ ⟨-64424509440, 14216341749, 28432683499, -115964116992, 115964116992⟩ :=
  Cache.leaf 322850971 (-6849672780) [arc4829,arc155,arc1347,arc399,arc735,arc296,arc1100,arc17390,arc173,arc158,arc88,arc249,arc26,arc99,arc64,arc104,arc191,arc645,arc62,arc434,arc592,arc141,arc31,arc72,arc403,arc1871,arc5958,arc100,arc197,arc2111,arc175,arc624,arc303,arc377,arc440,arc463,arc561,arc613,arc707,arc861,arc1000,arc1288,arc1505,arc1593,arc10218,arc11517,arc11518,arc11520,arc7620,arc5965,arc2912,arc122,arc21,arc89,arc270,arc192,arc4757,arc2427,arc2207,arc144,arc16,arc271,arc1468,arc167,arc927,arc818,arc5173,arc3164,arc3233,arc3234,arc2741,arc2985,arc3356,arc2676,arc2655,arc2882,arc2197,arc2356,arc2402,arc1949,arc2194,arc2334,arc2037,arc2550,arc2989,arc2450,arc2601,arc2656,arc2382,arc2852,arc7637,arc8876,arc663,arc5846,arc3306,arc2192,arc1053,arc74,arc5454,arc127,arc209,arc410,arc79,arc227,arc932] (by decide +kernel)

private theorem box285_2 : Covered ⟨-68719476736, 0, 14216341749, -231928233984, 0⟩ ⟨-64424509440, 14216341749, 28432683499, -115964116992, 115964116992⟩ :=
  @joinChecked ⟨-68719476736, 0, 14216341749, -231928233984, 0⟩ ⟨-64424509440, 14216341749, 28432683499, -115964116992, 115964116992⟩ 4 57982058496 box285_0 box285_1

private theorem box285_3 : Covered ⟨-68719476736, 0, 14216341749, -115964116992, 0⟩ ⟨-64424509440, 14216341749, 28432683499, 0, 115964116992⟩ :=
  Cache.leaf 272274944 (-6896862849) [arc4829,arc155,arc3968,arc399,arc735,arc296,arc106,arc1125,arc362,arc151,arc88,arc142,arc3267,arc5723,arc3165,arc770,arc364,arc811,arc360,arc1143,arc1709,arc1617,arc1811,arc86,arc12410,arc7348,arc5958,arc9708,arc5963,arc2111,arc7862,arc7131,arc2912,arc122,arc242,arc1420,arc7615,arc192,arc625,arc1247,arc2286,arc1052,arc1195,arc1592,arc1750,arc17321,arc290,arc5343,arc3268,arc4090,arc2192,arc8516,arc8163,arc5582,arc7866,arc7111,arc7880,arc7376,arc1570,arc932] (by decide +kernel)

private theorem box285_4 : Covered ⟨-68719476736, 0, 14216341749, -231928233984, 0⟩ ⟨-64424509440, 14216341749, 28432683499, 0, 115964116992⟩ :=
  @joinChecked ⟨-68719476736, 0, 14216341749, -231928233984, 0⟩ ⟨-64424509440, 14216341749, 28432683499, 0, 115964116992⟩ 3 (-115964116992) box285_2 box285_3

private theorem box285_5 : Covered ⟨-68719476736, 0, 14216341749, -231928233984, 115964116992⟩ ⟨-64424509440, 14216341749, 28432683499, 0, 231928233984⟩ :=
  Cache.leaf 562433045 (-6579329574) [arc5720,arc11519,arc263,arc155,arc1347,arc399,arc735,arc296,arc106,arc101,arc4091,arc158,arc88,arc249,arc650,arc99,arc64,arc908,arc364,arc2851,arc1057,arc1143,arc1601,arc2914,arc2403,arc5966,arc15079,arc709,arc5958,arc862,arc197,arc2111,arc4588,arc15148,arc17391,arc21165,arc707,arc861,arc1000,arc1288,arc1505,arc1593,arc2036,arc2629,arc2850,arc3687,arc4583,arc5073,arc7356,arc13543,arc6713,arc6223,arc2176,arc5167,arc242,arc1420,arc736,arc1611,arc625,arc2427,arc5459,arc144,arc16,arc271,arc3,arc51,arc320,arc2793,arc4498,arc6715,arc3636,arc3691,arc3962,arc4089,arc4497,arc4914,arc5845,arc6222,arc15149,arc12432,arc10867,arc17392,arc7624,arc7868,arc8519,arc7881,arc7882,arc8179,arc12430,arc21166,arc11524,arc7362,arc10235,arc3638,arc1053,arc8163,arc5582,arc4587,arc2580,arc410,arc392,arc264,arc1056] (by decide +kernel)

private theorem box285_6 : Covered ⟨-68719476736, 0, 14216341749, -231928233984, 0⟩ ⟨-64424509440, 14216341749, 28432683499, 0, 231928233984⟩ :=
  @joinChecked ⟨-68719476736, 0, 14216341749, -231928233984, 0⟩ ⟨-64424509440, 14216341749, 28432683499, 0, 231928233984⟩ 4 115964116992 box285_4 box285_5

theorem part285 : Covered ⟨-68719476736, 0, 14216341749, -231928233984, 0⟩ ⟨-64424509440, 14216341749, 28432683499, 0, 231928233984⟩ := box285_6

end C57a.Bloch
