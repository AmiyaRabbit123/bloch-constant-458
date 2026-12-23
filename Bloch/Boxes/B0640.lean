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
public import Bloch.Tiles.T026
public import Bloch.Tiles.T028
public import Bloch.Tiles.T029
public import Bloch.Tiles.T031
public import Bloch.Tiles.T032
public import Bloch.Tiles.T033
public import Bloch.Tiles.T039
public import Bloch.Tiles.T048

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 6 covered, 0 excluded, 577 arcs.
private theorem box640_0 : Covered ⟨-66571993088, 56865366999, 0, -289910292480, -115964116992⟩ ⟨-64424509440, 63973537873, 7108170874, -231928233984, -86973087744⟩ :=
  Cache.leaf 594472894 (-7259545131) [arc202,arc774,arc398,arc424,arc959,arc23,arc8,arc52,arc11,arc237,arc365,arc319,arc67,arc35,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc86,arc133,arc82,arc56,arc90,arc61,arc1157,arc581,arc573,arc553,arc518,arc533,arc525,arc473,arc486,arc479,arc409,arc433,arc423,arc396,arc414,arc408,arc358,arc379,arc384,arc274,arc306,arc324,arc251,arc295,arc304,arc624,arc350,arc69,arc219,arc33,arc6,arc128,arc27,arc2378,arc10,arc0,arc356,arc12,arc4,arc45,arc1,arc3,arc167,arc572,arc135,arc516,arc3052,arc91,arc29,arc430,arc25,arc429,arc312,arc40,arc1115,arc255,arc53,arc3563,arc12707,arc12708,arc12709,arc8581,arc8937,arc7853,arc7854,arc7367,arc7388,arc6556,arc6239,arc5467,arc5160,arc5355,arc5468,arc4824,arc4676,arc4579,arc4677,arc4754,arc4580,arc4490,arc4338,arc4276,arc5235,arc4748,arc325] (by decide +kernel)

private theorem box640_1 : Covered ⟨-66571993088, 56865366999, 7108170874, -289910292480, -115964116992⟩ ⟨-64424509440, 63973537873, 14216341749, -231928233984, -86973087744⟩ :=
  Cache.leaf 622447062 (-7089070479) [arc202,arc774,arc398,arc424,arc419,arc23,arc8,arc52,arc11,arc237,arc365,arc383,arc67,arc35,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc86,arc133,arc82,arc56,arc90,arc61,arc30,arc222,arc69,arc219,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc356,arc12,arc4,arc45,arc1,arc3,arc167,arc1031,arc5451,arc1986,arc2318,arc1327,arc595,arc516,arc3052,arc91,arc29,arc430,arc25,arc429,arc658,arc40,arc1115,arc255,arc53,arc2077,arc1570,arc325] (by decide +kernel)

private theorem box640_2 : Covered ⟨-66571993088, 56865366999, 0, -289910292480, -115964116992⟩ ⟨-64424509440, 63973537873, 14216341749, -231928233984, -86973087744⟩ :=
  @joinChecked ⟨-66571993088, 56865366999, 0, -289910292480, -115964116992⟩ ⟨-64424509440, 63973537873, 14216341749, -231928233984, -86973087744⟩ 2 7108170874 box640_0 box640_1

private theorem box640_3 : Covered ⟨-66571993088, 63973537873, 0, -289910292480, -115964116992⟩ ⟨-64424509440, 71081708748, 7108170874, -231928233984, -86973087744⟩ :=
  Cache.leaf 697190933 (-7209021822) [arc202,arc774,arc398,arc424,arc959,arc23,arc8,arc52,arc11,arc237,arc365,arc383,arc67,arc35,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc86,arc133,arc82,arc56,arc90,arc5007,arc247,arc3676,arc667,arc653,arc621,arc581,arc573,arc553,arc518,arc533,arc525,arc473,arc486,arc479,arc409,arc433,arc423,arc396,arc414,arc408,arc358,arc379,arc384,arc274,arc306,arc324,arc251,arc295,arc304,arc284,arc69,arc22,arc33,arc6,arc128,arc27,arc2378,arc10,arc0,arc356,arc12,arc4,arc45,arc1,arc3,arc167,arc572,arc1435,arc1580,arc2127,arc1970,arc7101,arc1159,arc540,arc3052,arc91,arc29,arc430,arc25,arc429,arc658,arc40,arc1115,arc255,arc53,arc3563,arc10328,arc8581,arc8937,arc9832,arc8229,arc9447,arc7388,arc6556,arc6239,arc5467,arc5160,arc5355,arc5468,arc4824,arc4676,arc4579,arc4677,arc4754,arc4580,arc4490,arc15202,arc5235,arc4748,arc325] (by decide +kernel)

private theorem box640_4 : Covered ⟨-66571993088, 63973537873, 7108170874, -289910292480, -115964116992⟩ ⟨-64424509440, 71081708748, 14216341749, -231928233984, -86973087744⟩ :=
  Cache.leaf 722569835 (-7034714210) [arc202,arc774,arc398,arc424,arc959,arc23,arc8,arc52,arc11,arc237,arc365,arc383,arc67,arc35,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc141,arc210,arc86,arc133,arc82,arc56,arc90,arc61,arc30,arc222,arc69,arc22,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc356,arc12,arc4,arc45,arc1,arc3,arc167,arc572,arc1435,arc1580,arc2127,arc1970,arc3075,arc3423,arc2097,arc1159,arc540,arc3052,arc91,arc29,arc430,arc25,arc429,arc658,arc40,arc1115,arc255,arc53,arc79,arc1570,arc325] (by decide +kernel)

private theorem box640_5 : Covered ⟨-66571993088, 63973537873, 0, -289910292480, -115964116992⟩ ⟨-64424509440, 71081708748, 14216341749, -231928233984, -86973087744⟩ :=
  @joinChecked ⟨-66571993088, 63973537873, 0, -289910292480, -115964116992⟩ ⟨-64424509440, 71081708748, 14216341749, -231928233984, -86973087744⟩ 2 7108170874 box640_3 box640_4

private theorem box640_6 : Covered ⟨-66571993088, 56865366999, 0, -289910292480, -115964116992⟩ ⟨-64424509440, 71081708748, 14216341749, -231928233984, -86973087744⟩ :=
  @joinChecked ⟨-66571993088, 56865366999, 0, -289910292480, -115964116992⟩ ⟨-64424509440, 71081708748, 14216341749, -231928233984, -86973087744⟩ 1 63973537873 box640_2 box640_5

private theorem box640_7 : Covered ⟨-66571993088, 56865366999, 0, -289910292480, -86973087744⟩ ⟨-64424509440, 63973537873, 14216341749, -231928233984, -57982058496⟩ :=
  Cache.leaf 722595893 (-6981491283) [arc202,arc393,arc398,arc424,arc959,arc23,arc8,arc52,arc11,arc237,arc365,arc319,arc67,arc35,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc86,arc133,arc82,arc56,arc90,arc61,arc30,arc222,arc226,arc22,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc161,arc12,arc4,arc45,arc1,arc3,arc167,arc927,arc2298,arc540,arc178,arc91,arc556,arc430,arc25,arc429,arc74,arc40,arc1115,arc255,arc53,arc3563,arc6747,arc12627,arc18489,arc11907,arc11908,arc11909,arc11112,arc11910,arc11911,arc11113,arc11114,arc4580,arc4490,arc4338,arc4276,arc4578,arc4491,arc4401,arc3902,arc4017,arc4331,arc3681,arc3587,arc3137,arc3680,arc3351,arc3008,arc3109,arc11491,arc1826,arc606,arc2033] (by decide +kernel)

private theorem box640_8 : Covered ⟨-66571993088, 63973537873, 0, -289910292480, -86973087744⟩ ⟨-64424509440, 71081708748, 14216341749, -231928233984, -57982058496⟩ :=
  Cache.leaf 817122847 (-6908596500) [arc202,arc774,arc398,arc424,arc959,arc23,arc8,arc52,arc11,arc237,arc365,arc117,arc67,arc35,arc17,arc20,arc2,arc81,arc5,arc187,arc14,arc141,arc31,arc86,arc133,arc82,arc56,arc90,arc5007,arc1812,arc742,arc775,arc769,arc711,arc667,arc653,arc621,arc581,arc573,arc553,arc518,arc533,arc525,arc473,arc486,arc479,arc409,arc433,arc423,arc396,arc414,arc408,arc358,arc379,arc384,arc274,arc306,arc324,arc251,arc295,arc304,arc265,arc315,arc347,arc1030,arc226,arc22,arc33,arc6,arc128,arc27,arc15,arc10,arc0,arc356,arc12,arc4,arc45,arc1,arc3,arc167,arc927,arc1810,arc1948,arc2463,arc3686,arc3960,arc5453,arc3311,arc3959,arc4911,arc3856,arc4088,arc3905,arc3739,arc9448,arc5106,arc91,arc556,arc430,arc25,arc429,arc74,arc119,arc1814,arc255,arc53,arc79,arc2358,arc1985,arc932] (by decide +kernel)

private theorem box640_9 : Covered ⟨-66571993088, 56865366999, 0, -289910292480, -86973087744⟩ ⟨-64424509440, 71081708748, 14216341749, -231928233984, -57982058496⟩ :=
  @joinChecked ⟨-66571993088, 56865366999, 0, -289910292480, -86973087744⟩ ⟨-64424509440, 71081708748, 14216341749, -231928233984, -57982058496⟩ 1 63973537873 box640_7 box640_8

private theorem box640_10 : Covered ⟨-66571993088, 56865366999, 0, -289910292480, -115964116992⟩ ⟨-64424509440, 71081708748, 14216341749, -231928233984, -57982058496⟩ :=
  @joinChecked ⟨-66571993088, 56865366999, 0, -289910292480, -115964116992⟩ ⟨-64424509440, 71081708748, 14216341749, -231928233984, -57982058496⟩ 4 (-86973087744) box640_6 box640_9

theorem part640 : Covered ⟨-66571993088, 56865366999, 0, -289910292480, -115964116992⟩ ⟨-64424509440, 71081708748, 14216341749, -231928233984, -57982058496⟩ := box640_10

end C57a.Bloch
