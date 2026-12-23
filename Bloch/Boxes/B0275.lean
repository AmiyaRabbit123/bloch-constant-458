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
public import Bloch.Tiles.T019
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T032

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 0 excluded, 326 arcs.
private theorem box275_0 : Covered ⟨-68719476736, 0, 14216341749, -289910292480, -57982058496⟩ ⟨-66571993088, 7108170874, 21324512624, -231928233984, 0⟩ :=
  Cache.leaf (-14471311) (-7229054259) [arc2910,arc5704,arc71,arc38,arc261,arc24,arc50,arc139,arc8,arc52,arc11,arc237,arc439,arc36,arc26,arc131,arc64,arc85,arc2,arc59,arc5,arc7,arc14,arc141,arc31,arc65,arc28,arc34,arc717,arc100,arc61,arc978,arc1363,arc69,arc78,arc480,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc16,arc992,arc2123,arc4474,arc739,arc780,arc795,arc623,arc647,arc665,arc545,arc575,arc591,arc485,arc501,arc519,arc6873,arc5828,arc926,arc847,arc2006,arc39,arc44,arc556,arc13,arc25,arc41,arc74,arc40,arc32,arc255,arc53,arc382,arc179,arc1857,arc1463,arc1624,arc2034,arc1258,arc1549,arc1446,arc1508,arc1498,arc1428,arc1590,arc1757,arc1667,arc1933,arc2317,arc2330,arc2846,arc3386,arc3302,arc4272,arc5062,arc5063,arc6697,arc8149,arc7342,arc9702,arc10211,arc9250,arc8844,arc8531,arc4488,arc4750,arc12469] (by decide +kernel)

private theorem box275_1 : Covered ⟨-68719476736, 7108170874, 14216341749, -289910292480, -57982058496⟩ ⟨-66571993088, 14216341749, 21324512624, -231928233984, 0⟩ :=
  Cache.leaf 73984669 (-7247277920) [arc3630,arc38,arc261,arc24,arc50,arc139,arc8,arc52,arc11,arc237,arc439,arc36,arc26,arc131,arc698,arc85,arc2,arc59,arc5,arc7,arc14,arc141,arc31,arc65,arc28,arc34,arc717,arc100,arc61,arc146,arc648,arc396,arc414,arc408,arc358,arc379,arc384,arc274,arc306,arc324,arc251,arc295,arc985,arc1089,arc1243,arc1013,arc3136,arc1512,arc69,arc219,arc480,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc16,arc992,arc565,arc1468,arc633,arc1390,arc1003,arc1737,arc2444,arc135,arc39,arc44,arc556,arc13,arc25,arc41,arc74,arc40,arc32,arc255,arc53,arc382,arc1609,arc1095] (by decide +kernel)

private theorem box275_2 : Covered ⟨-68719476736, 0, 14216341749, -289910292480, -57982058496⟩ ⟨-66571993088, 14216341749, 21324512624, -231928233984, 0⟩ :=
  @joinChecked ⟨-68719476736, 0, 14216341749, -289910292480, -57982058496⟩ ⟨-66571993088, 14216341749, 21324512624, -231928233984, 0⟩ 1 7108170874 box275_0 box275_1

private theorem box275_3 : Covered ⟨-68719476736, 0, 21324512624, -289910292480, -57982058496⟩ ⟨-66571993088, 14216341749, 28432683499, -231928233984, 0⟩ :=
  Cache.leaf 43716119 (-7080579586) [arc369,arc71,arc38,arc261,arc24,arc50,arc139,arc8,arc239,arc11,arc237,arc439,arc36,arc26,arc131,arc698,arc85,arc2,arc59,arc5,arc7,arc14,arc141,arc31,arc65,arc28,arc82,arc717,arc100,arc61,arc146,arc217,arc175,arc1111,arc69,arc78,arc480,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc16,arc3799,arc4738,arc3381,arc3382,arc3036,arc3103,arc3134,arc2647,arc2648,arc2760,arc2598,arc2782,arc3299,arc3520,arc4077,arc4570,arc4399,arc4663,arc4890,arc4891,arc5440,arc5831,arc5447,arc5707,arc6214,arc6215,arc6721,arc6722,arc1481,arc1331,arc1175,arc1063,arc1034,arc931,arc851,arc765,arc649,arc589,arc504,arc455,arc417,arc395,arc337,arc342,arc338,arc335,arc1409,arc2542,arc259,arc225,arc235,arc230,arc1440,arc1295,arc1227,arc1106,arc1083,arc1073,arc900,arc952,arc937,arc930,arc1014,arc1025,arc1986,arc1582,arc595,arc39,arc44,arc556,arc13,arc25,arc41,arc74,arc40,arc32,arc255,arc53,arc382,arc179,arc1823,arc1452,arc734] (by decide +kernel)

private theorem box275_4 : Covered ⟨-68719476736, 0, 14216341749, -289910292480, -57982058496⟩ ⟨-66571993088, 14216341749, 28432683499, -231928233984, 0⟩ :=
  @joinChecked ⟨-68719476736, 0, 14216341749, -289910292480, -57982058496⟩ ⟨-66571993088, 14216341749, 28432683499, -231928233984, 0⟩ 2 21324512624 box275_2 box275_3

theorem part275 : Covered ⟨-68719476736, 0, 14216341749, -289910292480, -57982058496⟩ ⟨-66571993088, 14216341749, 28432683499, -231928233984, 0⟩ := box275_4

end C57a.Bloch
