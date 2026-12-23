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
public import Bloch.Tiles.T014
public import Bloch.Tiles.T015
public import Bloch.Tiles.T017
public import Bloch.Tiles.T019
public import Bloch.Tiles.T025
public import Bloch.Tiles.T030
public import Bloch.Tiles.T035

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 0 excluded, 161 arcs.
private theorem box419_0 : Covered ⟨-68719476736, 0, 28432683499, -231928233984, -231928233984⟩ ⟨-64424509440, 14216341749, 42649025249, 0, -115964116992⟩ :=
  Cache.leaf (-277054138) (-6489979844) [arc202,arc38,arc642,arc4492,arc13522,arc3523,arc2126,arc1125,arc362,arc151,arc2031,arc383,arc67,arc35,arc17,arc1062,arc1199,arc442,arc370,arc1143,arc1304,arc791,arc210,arc1208,arc201,arc4468,arc717,arc2694,arc896,arc978,arc1038,arc171,arc1608,arc4018,arc2503,arc1020,arc445,arc5429,arc3595,arc1297,arc1561,arc3788,arc11650,arc2565,arc1589,arc822,arc809,arc39,arc2096,arc584,arc1913,arc2155,arc1836,arc4559,arc4279,arc6707,arc3379,arc2059,arc7313,arc9674,arc5821,arc820] (by decide +kernel)

private theorem box419_1 : Covered ⟨-68719476736, 0, 28432683499, -231928233984, -115964116992⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 0⟩ :=
  Cache.leaf (-38804989) (-6716627551) [arc823,arc38,arc1896,arc1882,arc735,arc2319,arc2126,arc1125,arc362,arc151,arc138,arc383,arc67,arc9728,arc698,arc85,arc706,arc442,arc360,arc1143,arc1304,arc791,arc210,arc86,arc201,arc4468,arc717,arc248,arc617,arc1812,arc4093,arc831,arc854,arc793,arc775,arc769,arc711,arc667,arc653,arc621,arc581,arc573,arc553,arc518,arc533,arc525,arc473,arc3584,arc3798,arc2268,arc2316,arc2423,arc1787,arc1921,arc1996,arc1445,arc1550,arc1586,arc723,arc867,arc965,arc662,arc760,arc985,arc1089,arc1243,arc5446,arc3136,arc1512,arc69,arc219,arc4832,arc4018,arc2503,arc2125,arc445,arc268,arc1087,arc1247,arc2631,arc5449,arc2350,arc3070,arc3558,arc964,arc39,arc2632,arc3268,arc1913,arc724,arc429,arc4559,arc4279,arc4086,arc2911,arc2059,arc2377,arc1609,arc1095] (by decide +kernel)

private theorem box419_2 : Covered ⟨-68719476736, 0, 28432683499, -231928233984, -231928233984⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 0⟩ :=
  @joinChecked ⟨-68719476736, 0, 28432683499, -231928233984, -231928233984⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 0⟩ 4 (-115964116992) box419_0 box419_1

theorem part419 : Covered ⟨-68719476736, 0, 28432683499, -231928233984, -231928233984⟩ ⟨-64424509440, 14216341749, 42649025249, 0, 0⟩ := box419_2

end C57a.Bloch
