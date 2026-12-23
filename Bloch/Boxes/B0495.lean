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
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022
public import Bloch.Tiles.T023
public import Bloch.Tiles.T024
public import Bloch.Tiles.T025
public import Bloch.Tiles.T026
public import Bloch.Tiles.T028
public import Bloch.Tiles.T030
public import Bloch.Tiles.T032
public import Bloch.Tiles.T033
public import Bloch.Tiles.T035
public import Bloch.Tiles.T039
public import Bloch.Tiles.T040
public import Bloch.Tiles.T045
public import Bloch.Tiles.T046
public import Bloch.Tiles.T057

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 1 excluded, 238 arcs.
private theorem box495_0 : Covered ⟨-68719476736, 28432683499, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 28432683499, 231928233984, -231928233984⟩ :=
  Cache.leaf 1473679538 2499416274 [arc10847,arc2915,arc6375,arc11533,arc11534,arc12436,arc6716,arc8167,arc84,arc98,arc459,arc454,arc67,arc3425,arc3727,arc4069,arc12533,arc8502,arc17574,arc6906,arc3110,arc6224,arc4831,arc2546,arc5858,arc1898,arc9718,arc11535,arc13568,arc15258,arc17522,arc17523,arc13671,arc17943,arc22099,arc22100,arc13672,arc10224,arc10925,arc10848,arc10225,arc2602,arc4501,arc2962,arc3565,arc10351,arc8168,arc3637,arc5583,arc2336,arc1699,arc2565,arc2949,arc5548,arc2983,arc10849,arc1894,arc4915,arc13570,arc6376,arc6706,arc6733,arc5860,arc1872,arc1710,arc9719,arc10297,arc5734,arc683,arc1058,arc10850] (by decide +kernel)

private theorem box495_1 : Covered ⟨-68719476736, 28432683499, 14216341749, 0, -231928233984⟩ ⟨-64424509440, 42649025249, 28432683499, 231928233984, 0⟩ :=
  Cache.leaf 1050798678 524785016 [arc13673,arc17564,arc22101,arc22102,arc22103,arc22104,arc22105,arc22106,arc22107,arc22108,arc22109,arc22110,arc22111,arc22112,arc22113,arc22114,arc22115,arc22116,arc22117,arc22118,arc22119,arc22120,arc22121,arc22122,arc22123,arc22124,arc22125,arc22126,arc22127,arc22128,arc22129,arc17944,arc8946,arc11630,arc1676,arc8563,arc6716,arc1499,arc1040,arc368,arc748,arc454,arc67,arc3425,arc3727,arc1130,arc1552,arc1884,arc411,arc66,arc43,arc6224,arc4831,arc3694,arc3391,arc3693,arc2795,arc889,arc6242,arc2242,arc7659,arc2198,arc10226,arc4501,arc2504,arc976,arc1201,arc1849,arc3637,arc8169,arc5708,arc1699,arc4281,arc2949,arc897,arc3079,arc7125,arc740,arc1441,arc3482,arc6376,arc3698,arc6733,arc2678,arc4214,arc2794,arc626,arc824,arc1430,arc1702] (by decide +kernel)

private theorem box495_2 : Covered ⟨-68719476736, 28432683499, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 28432683499, 231928233984, 0⟩ :=
  @joinChecked ⟨-68719476736, 28432683499, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 28432683499, 231928233984, 0⟩ 4 (-231928233984) box495_0 box495_1

private theorem box495_3 : Covered ⟨-68719476736, 28432683499, 14216341749, 231928233984, -463856467968⟩ ⟨-64424509440, 42649025249, 28432683499, 463856467968, 0⟩ :=
  checkedPrune 54 (by decide +kernel)

private theorem box495_4 : Covered ⟨-68719476736, 28432683499, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 28432683499, 463856467968, 0⟩ :=
  @joinChecked ⟨-68719476736, 28432683499, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 28432683499, 463856467968, 0⟩ 3 231928233984 box495_2 box495_3

private theorem box495_5 : Covered ⟨-68719476736, 28432683499, 14216341749, 0, 0⟩ ⟨-64424509440, 42649025249, 28432683499, 463856467968, 463856467968⟩ :=
  Cache.leaf 1024922404 (-3220499273) [arc2022,arc8522,arc13692,arc22130,arc15549,arc10997,arc5746,arc2130,arc1646,arc9722,arc2764,arc718,arc101,arc656,arc151,arc138,arc117,arc176,arc216,arc208,arc4996,arc364,arc857,arc1057,arc1436,arc1114,arc1411,arc9269,arc63,arc6098,arc10227,arc2675,arc10930,arc5963,arc7171,arc9264,arc9313,arc17945,arc12688,arc12689,arc17946,arc17947,arc22131,arc17948,arc15550,arc17949,arc11007,arc3744,arc1602,arc2143,arc1153,arc976,arc1201,arc17950,arc5351,arc3392,arc2286,arc1052,arc1195,arc1592,arc1750,arc2821,arc290,arc400,arc1850,arc5724,arc3426,arc3204,arc3395,arc22132,arc10344,arc4351,arc3859,arc2335,arc3599,arc4408,arc1396] (by decide +kernel)

private theorem box495_6 : Covered ⟨-68719476736, 28432683499, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 28432683499, 463856467968, 463856467968⟩ :=
  @joinChecked ⟨-68719476736, 28432683499, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 28432683499, 463856467968, 463856467968⟩ 4 0 box495_4 box495_5

theorem part495 : Covered ⟨-68719476736, 28432683499, 14216341749, 0, -463856467968⟩ ⟨-64424509440, 42649025249, 28432683499, 463856467968, 463856467968⟩ := box495_6

end C57a.Bloch
