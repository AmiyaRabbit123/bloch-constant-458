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
public import Bloch.Tiles.T022
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T030
public import Bloch.Tiles.T032
public import Bloch.Tiles.T039
public import Bloch.Tiles.T040
public import Bloch.Tiles.T045

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 0 excluded, 222 arcs.
private theorem box429_0 : Covered ⟨-68719476736, 14216341749, 28432683499, -231928233984, -231928233984⟩ ⟨-64424509440, 28432683499, 42649025249, -115964116992, -115964116992⟩ :=
  Cache.leaf (-71057914) (-6686527260) [arc202,arc38,arc398,arc1700,arc50,arc23,arc468,arc2002,arc362,arc151,arc2031,arc383,arc67,arc35,arc17,arc1062,arc1199,arc442,arc370,arc3073,arc913,arc791,arc210,arc86,arc201,arc82,arc717,arc248,arc3891,arc5330,arc566,arc4007,arc1038,arc171,arc1608,arc2790,arc128,arc2125,arc445,arc268,arc1262,arc161,arc1561,arc3788,arc11650,arc15137,arc17654,arc7588,arc7323,arc7324,arc7589,arc6344,arc6513,arc5556,arc4736,arc4888,arc4268,arc4269,arc3797,arc3628,arc3671,arc3948,arc3472,arc3672,arc4010,arc3346,arc3381,arc3382,arc3036,arc3103,arc3134,arc12379,arc7333,arc10240,arc3558,arc964,arc39,arc2096,arc584,arc430,arc2155,arc429,arc312,arc40,arc6386,arc2911,arc2059,arc4886,arc4658,arc6071,arc8818,arc1965,arc1966,arc1878,arc12574,arc15376,arc9742,arc7102,arc820] (by decide +kernel)

private theorem box429_1 : Covered ⟨-68719476736, 14216341749, 28432683499, -231928233984, -115964116992⟩ ⟨-64424509440, 28432683499, 42649025249, -115964116992, 0⟩ :=
  Cache.leaf 183831047 (-6711255147) [arc202,arc38,arc1896,arc1882,arc50,arc139,arc468,arc239,arc362,arc151,arc138,arc383,arc67,arc35,arc698,arc85,arc706,arc442,arc370,arc541,arc913,arc141,arc210,arc86,arc201,arc82,arc717,arc248,arc61,arc30,arc222,arc69,arc219,arc2462,arc6,arc128,arc186,arc445,arc268,arc619,arc161,arc12,arc4,arc1011,arc1068,arc531,arc1065,arc901,arc962,arc178,arc44,arc1478,arc430,arc724,arc671,arc74,arc40,arc1115,arc2422,arc2059,arc2377,arc1609,arc1095] (by decide +kernel)

private theorem box429_2 : Covered ⟨-68719476736, 14216341749, 28432683499, -231928233984, -231928233984⟩ ⟨-64424509440, 28432683499, 42649025249, -115964116992, 0⟩ :=
  @joinChecked ⟨-68719476736, 14216341749, 28432683499, -231928233984, -231928233984⟩ ⟨-64424509440, 28432683499, 42649025249, -115964116992, 0⟩ 4 (-115964116992) box429_0 box429_1

private theorem box429_3 : Covered ⟨-68719476736, 14216341749, 28432683499, -115964116992, -231928233984⟩ ⟨-64424509440, 28432683499, 42649025249, 0, 0⟩ :=
  Cache.leaf 29546632 (-6791746959) [arc202,arc1923,arc1896,arc1882,arc2880,arc2319,arc2126,arc1125,arc362,arc368,arc138,arc383,arc67,arc35,arc698,arc1130,arc2673,arc442,arc360,arc1143,arc1304,arc791,arc210,arc86,arc201,arc97,arc5819,arc2694,arc10234,arc6891,arc7862,arc4403,arc2796,arc6709,arc2503,arc2125,arc445,arc5429,arc3595,arc1297,arc10241,arc5449,arc2350,arc1068,arc531,arc1720,arc3477,arc2632,arc3268,arc1913,arc724,arc671,arc4559,arc4279,arc2582,arc2911,arc2059,arc2377,arc3263,arc820] (by decide +kernel)

private theorem box429_4 : Covered ⟨-68719476736, 14216341749, 28432683499, -231928233984, -231928233984⟩ ⟨-64424509440, 28432683499, 42649025249, 0, 0⟩ :=
  @joinChecked ⟨-68719476736, 14216341749, 28432683499, -231928233984, -231928233984⟩ ⟨-64424509440, 28432683499, 42649025249, 0, 0⟩ 3 (-115964116992) box429_2 box429_3

theorem part429 : Covered ⟨-68719476736, 14216341749, 28432683499, -231928233984, -231928233984⟩ ⟨-64424509440, 28432683499, 42649025249, 0, 0⟩ := box429_4

end C57a.Bloch
