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
public import Bloch.Tiles.T021
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T032
public import Bloch.Tiles.T035
public import Bloch.Tiles.T045

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 6 covered, 0 excluded, 603 arcs.
private theorem box418_0 : Covered ⟨-66571993088, 0, 28432683499, -347892350976, -115964116992⟩ ⟨-64424509440, 7108170874, 35540854374, -289910292480, -57982058496⟩ :=
  Cache.leaf (-76010539) (-6586964540) [arc4749,arc9698,arc6888,arc5704,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc237,arc80,arc36,arc996,arc719,arc1374,arc85,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc65,arc28,arc82,arc56,arc524,arc61,arc30,arc4903,arc171,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc1189,arc10862,arc12570,arc12467,arc3381,arc5692,arc6519,arc6210,arc5565,arc9241,arc4079,arc3068,arc809,arc39,arc91,arc29,arc13,arc25,arc41,arc658,arc40,arc32,arc255,arc605,arc382,arc179,arc4209,arc1903,arc1956,arc2016,arc2048,arc3420,arc3158,arc3192,arc3298,arc3003,arc3421,arc3380,arc3223,arc3475,arc3347,arc2715,arc3159,arc3303,arc2945,arc3733,arc4139,arc3675,arc4016,arc4333,arc3678,arc4275,arc4673,arc4488,arc4750,arc4822,arc4902] (by decide +kernel)

private theorem box418_1 : Covered ⟨-66571993088, 7108170874, 28432683499, -347892350976, -115964116992⟩ ⟨-64424509440, 14216341749, 35540854374, -289910292480, -57982058496⟩ :=
  Cache.leaf (-9932747) (-6611596552) [arc369,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc237,arc80,arc319,arc996,arc35,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc65,arc28,arc82,arc56,arc524,arc617,arc1812,arc4093,arc831,arc854,arc793,arc775,arc769,arc711,arc667,arc653,arc621,arc581,arc573,arc553,arc518,arc533,arc525,arc473,arc486,arc479,arc409,arc2316,arc2423,arc1787,arc1921,arc1996,arc5334,arc3035,arc174,arc352,arc171,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc45,arc1448,arc1271,arc998,arc1146,arc39,arc91,arc29,arc13,arc25,arc41,arc658,arc40,arc32,arc75,arc605,arc382,arc920,arc1109] (by decide +kernel)

private theorem box418_2 : Covered ⟨-66571993088, 0, 28432683499, -347892350976, -115964116992⟩ ⟨-64424509440, 14216341749, 35540854374, -289910292480, -57982058496⟩ :=
  @joinChecked ⟨-66571993088, 0, 28432683499, -347892350976, -115964116992⟩ ⟨-64424509440, 14216341749, 35540854374, -289910292480, -57982058496⟩ 1 7108170874 box418_0 box418_1

private theorem box418_3 : Covered ⟨-66571993088, 0, 35540854374, -347892350976, -115964116992⟩ ⟨-64424509440, 14216341749, 42649025249, -289910292480, -57982058496⟩ :=
  Cache.leaf (-35713993) (-6467838530) [arc369,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc237,arc365,arc319,arc996,arc719,arc17,arc85,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc65,arc28,arc82,arc56,arc248,arc617,arc247,arc1157,arc975,arc648,arc2107,arc1051,arc352,arc171,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc45,arc12570,arc12467,arc12390,arc13492,arc9244,arc10292,arc11667,arc5954,arc5697,arc5147,arc4740,arc4398,arc3585,arc3224,arc2841,arc2621,arc2568,arc2813,arc2622,arc2695,arc2623,arc2515,arc2649,arc2842,arc2872,arc2941,arc3106,arc3069,arc3264,arc3387,arc3197,arc3521,arc4014,arc4140,arc4746,arc4897,arc5339,arc5955,arc6084,arc4817,arc5699,arc6882,arc5829,arc4744,arc998,arc1146,arc39,arc91,arc29,arc13,arc25,arc41,arc658,arc40,arc32,arc75,arc605,arc382,arc3787,arc1109] (by decide +kernel)

private theorem box418_4 : Covered ⟨-66571993088, 0, 28432683499, -347892350976, -115964116992⟩ ⟨-64424509440, 14216341749, 42649025249, -289910292480, -57982058496⟩ :=
  @joinChecked ⟨-66571993088, 0, 28432683499, -347892350976, -115964116992⟩ ⟨-64424509440, 14216341749, 42649025249, -289910292480, -57982058496⟩ 2 35540854374 box418_2 box418_3

private theorem box418_5 : Covered ⟨-66571993088, 0, 28432683499, -347892350976, -57982058496⟩ ⟨-64424509440, 7108170874, 42649025249, -289910292480, 0⟩ :=
  Cache.leaf 14259692 (-6481418535) [arc4749,arc5969,arc5731,arc4493,arc4835,arc4410,arc4504,arc17634,arc8177,arc1191,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc439,arc36,arc26,arc719,arc1374,arc85,arc2,arc59,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc4148,arc524,arc61,arc30,arc222,arc69,arc78,arc33,arc6,arc129,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc45,arc1,arc4901,arc3162,arc3305,arc3594,arc2820,arc3387,arc3197,arc3521,arc4014,arc4140,arc4746,arc4897,arc5339,arc5955,arc6084,arc6212,arc6213,arc6356,arc6889,arc7099,arc7100,arc2498,arc1627,arc2069,arc2626,arc5338,arc7094,arc1177,arc1146,arc39,arc44,arc372,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc130,arc3677,arc470,arc435,arc374,arc341,arc351,arc326,arc353,arc3303,arc2945,arc3733,arc4139,arc3675,arc4016,arc4333,arc3678,arc4275,arc4673,arc4488,arc4750,arc4822,arc4902] (by decide +kernel)

private theorem box418_6 : Covered ⟨-66571993088, 7108170874, 28432683499, -347892350976, -57982058496⟩ ⟨-64424509440, 14216341749, 42649025249, -289910292480, 0⟩ :=
  Cache.leaf 89198956 (-6478684763) [arc369,arc1191,arc38,arc47,arc24,arc50,arc23,arc8,arc52,arc11,arc18,arc439,arc36,arc26,arc719,arc1374,arc85,arc2,arc59,arc5,arc7,arc14,arc19,arc31,arc65,arc28,arc34,arc56,arc524,arc710,arc1812,arc742,arc775,arc769,arc711,arc667,arc653,arc621,arc581,arc573,arc553,arc518,arc533,arc525,arc473,arc486,arc479,arc409,arc433,arc423,arc396,arc414,arc408,arc358,arc379,arc384,arc274,arc306,arc324,arc251,arc295,arc304,arc1089,arc1313,arc350,arc69,arc78,arc33,arc6,arc129,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc45,arc1,arc628,arc5956,arc2501,arc2717,arc3012,arc1858,arc2068,arc2236,arc2018,arc2255,arc2498,arc1627,arc2069,arc2654,arc2177,arc1988,arc1759,arc1440,arc1295,arc1227,arc1106,arc1083,arc4336,arc4904,arc1657,arc39,arc44,arc372,arc13,arc25,arc41,arc74,arc40,arc32,arc75,arc53,arc103,arc130,arc1109] (by decide +kernel)

private theorem box418_7 : Covered ⟨-66571993088, 0, 28432683499, -347892350976, -57982058496⟩ ⟨-64424509440, 14216341749, 42649025249, -289910292480, 0⟩ :=
  @joinChecked ⟨-66571993088, 0, 28432683499, -347892350976, -57982058496⟩ ⟨-64424509440, 14216341749, 42649025249, -289910292480, 0⟩ 1 7108170874 box418_5 box418_6

private theorem box418_8 : Covered ⟨-66571993088, 0, 28432683499, -347892350976, -115964116992⟩ ⟨-64424509440, 14216341749, 42649025249, -289910292480, 0⟩ :=
  @joinChecked ⟨-66571993088, 0, 28432683499, -347892350976, -115964116992⟩ ⟨-64424509440, 14216341749, 42649025249, -289910292480, 0⟩ 4 (-57982058496) box418_4 box418_7

private theorem box418_9 : Covered ⟨-66571993088, 0, 28432683499, -289910292480, -115964116992⟩ ⟨-64424509440, 14216341749, 42649025249, -231928233984, 0⟩ :=
  Cache.leaf (-437051) (-6541892143) [arc369,arc71,arc38,arc261,arc24,arc50,arc139,arc8,arc52,arc11,arc237,arc439,arc36,arc67,arc35,arc698,arc85,arc2,arc59,arc5,arc7,arc14,arc141,arc31,arc86,arc133,arc82,arc717,arc248,arc61,arc30,arc222,arc69,arc78,arc480,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc2350,arc3070,arc3558,arc1065,arc901,arc39,arc44,arc556,arc13,arc25,arc41,arc74,arc40,arc32,arc255,arc605,arc382,arc3846,arc1823,arc2812,arc632] (by decide +kernel)

private theorem box418_10 : Covered ⟨-66571993088, 0, 28432683499, -347892350976, -115964116992⟩ ⟨-64424509440, 14216341749, 42649025249, -231928233984, 0⟩ :=
  @joinChecked ⟨-66571993088, 0, 28432683499, -347892350976, -115964116992⟩ ⟨-64424509440, 14216341749, 42649025249, -231928233984, 0⟩ 3 (-289910292480) box418_8 box418_9

theorem part418 : Covered ⟨-66571993088, 0, 28432683499, -347892350976, -115964116992⟩ ⟨-64424509440, 14216341749, 42649025249, -231928233984, 0⟩ := box418_10

end C57a.Bloch
