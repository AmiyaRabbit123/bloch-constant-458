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
public import Bloch.Tiles.T022
public import Bloch.Tiles.T025
public import Bloch.Tiles.T032
public import Bloch.Tiles.T033
public import Bloch.Tiles.T036
public import Bloch.Tiles.T045
public import Bloch.Tiles.T046
public import Bloch.Tiles.T062

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 2 covered, 2 excluded, 186 arcs.
private theorem box726_0 : Covered ⟨-60129542144, 56865366999, 14216341749, -463856467968, -231928233984⟩ ⟨-55834574848, 71081708748, 28432683499, -347892350976, -115964116992⟩ :=
  checkedPrune 57 (by decide +kernel)

private theorem box726_1 : Covered ⟨-60129542144, 56865366999, 14216341749, -347892350976, -231928233984⟩ ⟨-55834574848, 71081708748, 28432683499, -231928233984, -115964116992⟩ :=
  Cache.leaf 623489236 (-6121350471) [arc202,arc774,arc642,arc254,arc419,arc23,arc715,arc52,arc773,arc875,arc365,arc383,arc67,arc35,arc17,arc20,arc1802,arc460,arc5,arc187,arc14,arc141,arc210,arc86,arc133,arc82,arc56,arc90,arc617,arc247,arc146,arc217,arc114,arc78,arc33,arc6,arc128,arc441,arc1135,arc10,arc2113,arc356,arc12,arc172,arc45,arc1,arc1348,arc2221,arc2109,arc900,arc952,arc937,arc1701,arc1379,arc135,arc39,arc91,arc29,arc430,arc25,arc429,arc658,arc40,arc1115,arc255,arc6234,arc12684,arc13957,arc7134,arc7135,arc6546,arc6105,arc5971,arc5587,arc5078,arc5079,arc17419,arc9673,arc4658,arc920,arc1214] (by decide +kernel)

private theorem box726_2 : Covered ⟨-60129542144, 56865366999, 14216341749, -463856467968, -231928233984⟩ ⟨-55834574848, 71081708748, 28432683499, -231928233984, -115964116992⟩ :=
  @joinChecked ⟨-60129542144, 56865366999, 14216341749, -463856467968, -231928233984⟩ ⟨-55834574848, 71081708748, 28432683499, -231928233984, -115964116992⟩ 3 (-347892350976) box726_0 box726_1

private theorem box726_3 : Covered ⟨-60129542144, 56865366999, 14216341749, -463856467968, -115964116992⟩ ⟨-55834574848, 71081708748, 28432683499, -347892350976, 0⟩ :=
  checkedPrune 57 (by decide +kernel)

private theorem box726_4 : Covered ⟨-60129542144, 56865366999, 14216341749, -347892350976, -115964116992⟩ ⟨-55834574848, 71081708748, 28432683499, -231928233984, 0⟩ :=
  Cache.leaf 903021184 (-5702543708) [arc2599,arc71,arc38,arc261,arc424,arc1046,arc23,arc8,arc52,arc11,arc237,arc365,arc319,arc67,arc35,arc17,arc20,arc2,arc42,arc5,arc7,arc14,arc141,arc31,arc86,arc133,arc82,arc56,arc245,arc61,arc30,arc114,arc22,arc33,arc6,arc128,arc89,arc15,arc10,arc0,arc161,arc12,arc4,arc45,arc1,arc3,arc167,arc927,arc3685,arc2049,arc2577,arc2792,arc2544,arc2578,arc3311,arc3959,arc4911,arc3856,arc4496,arc2193,arc2426,arc1887,arc372,arc13,arc1080,arc41,arc1033,arc119,arc1115,arc255,arc53,arc103,arc4153,arc3554,arc3105,arc3555,arc4271,arc2093,arc8603,arc8265,arc6554,arc5238,arc3953,arc3227,arc2844,arc2285,arc1625,arc1392,arc1181,arc842,arc702,arc598,arc2477,arc2716,arc2946,arc3196,arc3589,arc4204,arc4094,arc4762,arc4917,arc4687,arc24181,arc17952,arc12500] (by decide +kernel)

private theorem box726_5 : Covered ⟨-60129542144, 56865366999, 14216341749, -463856467968, -115964116992⟩ ⟨-55834574848, 71081708748, 28432683499, -231928233984, 0⟩ :=
  @joinChecked ⟨-60129542144, 56865366999, 14216341749, -463856467968, -115964116992⟩ ⟨-55834574848, 71081708748, 28432683499, -231928233984, 0⟩ 3 (-347892350976) box726_3 box726_4

private theorem box726_6 : Covered ⟨-60129542144, 56865366999, 14216341749, -463856467968, -231928233984⟩ ⟨-55834574848, 71081708748, 28432683499, -231928233984, 0⟩ :=
  @joinChecked ⟨-60129542144, 56865366999, 14216341749, -463856467968, -231928233984⟩ ⟨-55834574848, 71081708748, 28432683499, -231928233984, 0⟩ 4 (-115964116992) box726_2 box726_5

theorem part726 : Covered ⟨-60129542144, 56865366999, 14216341749, -463856467968, -231928233984⟩ ⟨-55834574848, 71081708748, 28432683499, -231928233984, 0⟩ := box726_6

end C57a.Bloch
