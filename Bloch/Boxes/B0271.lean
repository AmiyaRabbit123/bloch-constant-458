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
public import Bloch.Tiles.T029
public import Bloch.Tiles.T044

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 4 covered, 0 excluded, 472 arcs.
private theorem box271_0 : Covered ⟨-68719476736, 0, 14216341749, -289910292480, -115964116992⟩ ⟨-66571993088, 7108170874, 21324512624, -260919263232, -57982058496⟩ :=
  Cache.leaf (-179932842) (-7149246304) [arc823,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc237,arc80,arc36,arc67,arc35,arc17,arc85,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc65,arc28,arc82,arc717,arc524,arc896,arc978,arc1363,arc352,arc171,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc5940,arc17212,arc7584,arc6344,arc6513,arc5556,arc4736,arc4888,arc4268,arc4269,arc3797,arc3628,arc3671,arc3948,arc3472,arc3672,arc4010,arc3346,arc3381,arc3382,arc3036,arc3103,arc3134,arc2647,arc2648,arc2760,arc2598,arc2782,arc3299,arc3520,arc4077,arc4570,arc4399,arc4663,arc4890,arc7081,arc6351,arc5438,arc6350,arc6872,arc5439,arc6352,arc6691,arc5694,arc2759,arc1352,arc998,arc149,arc39,arc91,arc29,arc13,arc25,arc429,arc312,arc40,arc32,arc255,arc605,arc2282,arc5141,arc17220,arc5143,arc4737,arc4472,arc4199,arc4135,arc3894,arc3517,arc3345,arc3102,arc2738,arc2538,arc2296,arc2003,arc1902,arc1623,arc1562,arc1549,arc3515,arc3516,arc3420,arc3158,arc3192,arc3298,arc3003,arc3421,arc3380,arc3223,arc3475,arc3347,arc2715,arc3159,arc6695,arc632] (by decide +kernel)

private theorem box271_1 : Covered ⟨-68719476736, 7108170874, 14216341749, -289910292480, -115964116992⟩ ⟨-66571993088, 14216341749, 21324512624, -260919263232, -57982058496⟩ :=
  Cache.leaf (-86669650) (-7187435470) [arc202,arc38,arc261,arc24,arc50,arc23,arc8,arc52,arc11,arc237,arc80,arc36,arc67,arc35,arc17,arc85,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc65,arc28,arc82,arc717,arc524,arc617,arc247,arc7834,arc7835,arc7836,arc6202,arc6203,arc6340,arc5554,arc5942,arc5943,arc4735,arc4889,arc4984,arc3518,arc3584,arc3798,arc2268,arc2316,arc2423,arc1787,arc1921,arc1996,arc1445,arc1550,arc1586,arc723,arc4739,arc2017,arc840,arc174,arc352,arc171,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc1189,arc7317,arc9226,arc7832,arc3346,arc3381,arc3382,arc3036,arc3103,arc3134,arc2647,arc2648,arc2760,arc2598,arc2782,arc3299,arc3520,arc4077,arc4570,arc4399,arc4663,arc4890,arc4891,arc3800,arc3349,arc2909,arc2569,arc2253,arc2060,arc1969,arc1685,arc4329,arc926,arc847,arc149,arc39,arc91,arc29,arc13,arc25,arc429,arc74,arc40,arc32,arc255,arc605,arc382,arc1609,arc1095] (by decide +kernel)

private theorem box271_2 : Covered ⟨-68719476736, 0, 14216341749, -289910292480, -115964116992⟩ ⟨-66571993088, 14216341749, 21324512624, -260919263232, -57982058496⟩ :=
  @joinChecked ⟨-68719476736, 0, 14216341749, -289910292480, -115964116992⟩ ⟨-66571993088, 14216341749, 21324512624, -260919263232, -57982058496⟩ 1 7108170874 box271_0 box271_1

private theorem box271_3 : Covered ⟨-68719476736, 0, 14216341749, -260919263232, -115964116992⟩ ⟨-66571993088, 14216341749, 21324512624, -231928233984, -57982058496⟩ :=
  Cache.leaf (-127040035) (-7201359192) [arc202,arc38,arc261,arc1700,arc50,arc23,arc8,arc52,arc11,arc237,arc80,arc36,arc67,arc35,arc698,arc85,arc2,arc59,arc5,arc187,arc14,arc141,arc31,arc65,arc28,arc82,arc717,arc524,arc896,arc978,arc1363,arc352,arc171,arc33,arc6,arc128,arc27,arc1135,arc10,arc0,arc161,arc12,arc4,arc2350,arc3070,arc531,arc964,arc39,arc91,arc29,arc13,arc25,arc429,arc312,arc40,arc32,arc255,arc605,arc2377,arc3846,arc1823,arc1452,arc632] (by decide +kernel)

private theorem box271_4 : Covered ⟨-68719476736, 0, 14216341749, -289910292480, -115964116992⟩ ⟨-66571993088, 14216341749, 21324512624, -231928233984, -57982058496⟩ :=
  @joinChecked ⟨-68719476736, 0, 14216341749, -289910292480, -115964116992⟩ ⟨-66571993088, 14216341749, 21324512624, -231928233984, -57982058496⟩ 3 (-260919263232) box271_2 box271_3

private theorem box271_5 : Covered ⟨-68719476736, 0, 21324512624, -289910292480, -115964116992⟩ ⟨-66571993088, 14216341749, 28432683499, -231928233984, -57982058496⟩ :=
  Cache.leaf (-106697006) (-7033180066) [arc823,arc38,arc261,arc1700,arc50,arc23,arc8,arc52,arc11,arc237,arc439,arc36,arc67,arc35,arc17,arc85,arc2,arc59,arc5,arc187,arc14,arc141,arc31,arc65,arc133,arc82,arc717,arc524,arc617,arc247,arc775,arc7835,arc7836,arc6202,arc6203,arc6340,arc5554,arc5942,arc5943,arc4735,arc4889,arc4984,arc3518,arc3584,arc3798,arc2268,arc2316,arc2423,arc1787,arc1921,arc1996,arc1445,arc1550,arc1586,arc7842,arc840,arc174,arc352,arc171,arc33,arc691,arc128,arc27,arc1135,arc10,arc0,arc161,arc12,arc4,arc5940,arc9223,arc11457,arc11458,arc11459,arc7584,arc6344,arc6513,arc5556,arc4736,arc4888,arc4268,arc4269,arc3797,arc3628,arc3671,arc3948,arc3472,arc3672,arc4010,arc3346,arc3381,arc3382,arc3036,arc3103,arc3134,arc2647,arc2648,arc2760,arc2598,arc2782,arc3299,arc3520,arc4077,arc4570,arc4399,arc4663,arc4890,arc4891,arc5440,arc5831,arc5447,arc5707,arc6214,arc6215,arc6721,arc6722,arc7632,arc7876,arc8528,arc8174,arc8175,arc8872,arc9736,arc765,arc649,arc589,arc504,arc455,arc417,arc395,arc337,arc1777,arc633,arc508,arc149,arc39,arc91,arc29,arc13,arc25,arc429,arc74,arc40,arc32,arc255,arc605,arc382,arc3846,arc5821,arc2812,arc632] (by decide +kernel)

private theorem box271_6 : Covered ⟨-68719476736, 0, 14216341749, -289910292480, -115964116992⟩ ⟨-66571993088, 14216341749, 28432683499, -231928233984, -57982058496⟩ :=
  @joinChecked ⟨-68719476736, 0, 14216341749, -289910292480, -115964116992⟩ ⟨-66571993088, 14216341749, 28432683499, -231928233984, -57982058496⟩ 2 21324512624 box271_4 box271_5

theorem part271 : Covered ⟨-68719476736, 0, 14216341749, -289910292480, -115964116992⟩ ⟨-66571993088, 14216341749, 28432683499, -231928233984, -57982058496⟩ := box271_6

end C57a.Bloch
