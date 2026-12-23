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
public import Bloch.Tiles.T028
public import Bloch.Tiles.T035
public import Bloch.Tiles.T039
public import Bloch.Tiles.T040
public import Bloch.Tiles.T045
public import Bloch.Tiles.T056

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 0 excluded, 264 arcs.
private theorem box421_0 : Covered ⟨-68719476736, 0, 28432683499, -231928233984, 0⟩ ⟨-64424509440, 14216341749, 42649025249, -115964116992, 115964116992⟩ :=
  Cache.leaf 281287320 (-6526109051) [arc789,arc966,arc974,arc1266,arc1644,arc1655,arc1883,arc1960,arc1914,arc2128,arc2258,arc2300,arc2321,arc2697,arc2745,arc4344,arc2273,arc155,arc1347,arc399,arc735,arc296,arc1100,arc239,arc173,arc158,arc88,arc249,arc3267,arc131,arc64,arc104,arc364,arc442,arc62,arc541,arc592,arc141,arc31,arc86,arc3271,arc1871,arc554,arc100,arc197,arc30,arc114,arc7131,arc2912,arc122,arc21,arc89,arc120,arc268,arc1087,arc991,arc12,arc4,arc16,arc620,arc1468,arc528,arc1328,arc1070,arc109,arc3306,arc2192,arc8516,arc74,arc5454,arc127,arc209,arc53,arc103,arc130,arc458,arc1291,arc1860,arc3229,arc3596,arc3738,arc3958,arc427,arc467,arc436,arc535,arc576,arc538,arc640,arc670,arc644,arc741,arc838,arc766] (by decide +kernel)

private theorem box421_1 : Covered ⟨-68719476736, 0, 28432683499, -231928233984, 115964116992⟩ ⟨-64424509440, 14216341749, 42649025249, -115964116992, 231928233984⟩ :=
  Cache.leaf 468699868 (-6281886681) [arc152,arc155,arc1347,arc399,arc735,arc296,arc106,arc17390,arc173,arc158,arc88,arc249,arc650,arc99,arc64,arc908,arc364,arc2851,arc360,arc434,arc592,arc4759,arc31,arc72,arc403,arc709,arc162,arc627,arc197,arc2111,arc15364,arc21604,arc17635,arc17636,arc17637,arc15148,arc561,arc613,arc707,arc861,arc1000,arc1288,arc1505,arc1593,arc2036,arc2629,arc2850,arc3687,arc4583,arc5073,arc7356,arc13543,arc6713,arc6223,arc37,arc122,arc21,arc189,arc270,arc192,arc4757,arc2427,arc2207,arc144,arc349,arc271,arc3,arc51,arc320,arc1386,arc2955,arc3564,arc5260,arc8556,arc4498,arc3740,arc3636,arc3691,arc3962,arc4089,arc4497,arc4914,arc5845,arc6222,arc6902,arc6903,arc6538,arc6904,arc6905,arc10867,arc8532,arc7379,arc787,arc118,arc2192,arc1053,arc367,arc7121,arc4587,arc209,arc410,arc79,arc264,arc1056] (by decide +kernel)

private theorem box421_2 : Covered ⟨-68719476736, 0, 28432683499, -231928233984, 0⟩ ⟨-64424509440, 14216341749, 42649025249, -115964116992, 231928233984⟩ :=
  @joinChecked ⟨-68719476736, 0, 28432683499, -231928233984, 0⟩ ⟨-64424509440, 14216341749, 42649025249, -115964116992, 231928233984⟩ 4 115964116992 box421_0 box421_1

private theorem box421_3 : Covered ⟨-68719476736, 0, 28432683499, -115964116992, 0⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 231928233984⟩ :=
  Cache.leaf 360177034 (-6424151262) [arc4829,arc155,arc1222,arc399,arc735,arc296,arc106,arc101,arc362,arc151,arc88,arc142,arc176,arc5723,arc3165,arc104,arc364,arc811,arc360,arc1143,arc1709,arc1617,arc1811,arc86,arc3271,arc7348,arc5958,arc9708,arc5963,arc2111,arc9264,arc13693,arc2762,arc5965,arc2176,arc5167,arc242,arc1420,arc270,arc192,arc1087,arc1247,arc2286,arc1052,arc1195,arc1592,arc1750,arc51,arc290,arc6373,arc13554,arc10867,arc8532,arc7379,arc7378,arc4090,arc3638,arc1053,arc8163,arc5582,arc4587,arc2580,arc7880,arc2077,arc1570,arc932] (by decide +kernel)

private theorem box421_4 : Covered ⟨-68719476736, 0, 28432683499, -231928233984, 0⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 231928233984⟩ :=
  @joinChecked ⟨-68719476736, 0, 28432683499, -231928233984, 0⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 231928233984⟩ 3 (-115964116992) box421_2 box421_3

theorem part421 : Covered ⟨-68719476736, 0, 28432683499, -231928233984, 0⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 231928233984⟩ := box421_4

end C57a.Bloch
