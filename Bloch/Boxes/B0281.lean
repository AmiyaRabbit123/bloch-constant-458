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
public import Bloch.Tiles.T011
public import Bloch.Tiles.T012
public import Bloch.Tiles.T013
public import Bloch.Tiles.T014
public import Bloch.Tiles.T018
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 5 covered, 0 excluded, 472 arcs.
private theorem box281_0 : Covered ⟨-66571993088, 0, 14216341749, -347892350976, 0⟩ ⟨-64424509440, 7108170874, 21324512624, -289910292480, 28991029248⟩ :=
  Cache.leaf 101292610 (-6899915071) [arc789,arc966,arc974,arc1266,arc4835,arc4410,arc7130,arc8177,arc1191,arc38,arc47,arc24,arc50,arc139,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc60,arc30,arc222,arc69,arc78,arc480,arc6,arc21,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc1,arc3068,arc2627,arc5241,arc3679,arc4487,arc1073,arc900,arc8498,arc4674,arc1794,arc39,arc44,arc556,arc13,arc25,arc41,arc74,arc40,arc32,arc58,arc53,arc103,arc130,arc458,arc606,arc427,arc467,arc436,arc535,arc576,arc538,arc640,arc670,arc644,arc741,arc838,arc766] (by decide +kernel)

private theorem box281_1 : Covered ⟨-66571993088, 0, 14216341749, -347892350976, 28991029248⟩ ⟨-64424509440, 7108170874, 21324512624, -289910292480, 57982058496⟩ :=
  Cache.leaf 149931757 (-6872825350) [arc93,arc1246,arc38,arc47,arc24,arc177,arc139,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc110,arc627,arc60,arc1137,arc217,arc274,arc306,arc324,arc251,arc295,arc304,arc265,arc315,arc347,arc303,arc377,arc440,arc463,arc561,arc2206,arc946,arc348,arc219,arc480,arc6,arc21,arc89,arc15,arc68,arc0,arc9,arc94,arc4,arc16,arc1,arc3,arc438,arc5241,arc3679,arc4487,arc5159,arc5244,arc5718,arc937,arc930,arc1014,arc1025,arc1004,arc1039,arc1136,arc1178,arc1365,arc1970,arc516,arc178,arc44,arc109,arc13,arc25,arc123,arc87,arc119,arc32,arc58,arc53,arc79,arc227,arc325] (by decide +kernel)

private theorem box281_2 : Covered ⟨-66571993088, 0, 14216341749, -347892350976, 0⟩ ⟨-64424509440, 7108170874, 21324512624, -289910292480, 57982058496⟩ :=
  @joinChecked ⟨-66571993088, 0, 14216341749, -347892350976, 0⟩ ⟨-64424509440, 7108170874, 21324512624, -289910292480, 57982058496⟩ 4 28991029248 box281_0 box281_1

private theorem box281_3 : Covered ⟨-66571993088, 0, 21324512624, -347892350976, 0⟩ ⟨-64424509440, 7108170874, 28432683499, -289910292480, 57982058496⟩ :=
  Cache.leaf 109214896 (-6740752464) [arc420,arc2204,arc1246,arc38,arc47,arc24,arc177,arc139,arc8,arc48,arc11,arc18,arc439,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc60,arc30,arc222,arc226,arc219,arc480,arc6,arc21,arc89,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc1,arc628,arc2140,arc1627,arc2069,arc2626,arc2139,arc2499,arc3009,arc2789,arc3593,arc4575,arc3679,arc4487,arc5159,arc900,arc952,arc937,arc930,arc1014,arc1025,arc1004,arc1039,arc1136,arc1178,arc1365,arc1970,arc2298,arc540,arc178,arc44,arc109,arc13,arc25,arc123,arc87,arc119,arc32,arc58,arc53,arc79,arc130,arc421,arc148] (by decide +kernel)

private theorem box281_4 : Covered ⟨-66571993088, 0, 14216341749, -347892350976, 0⟩ ⟨-64424509440, 7108170874, 28432683499, -289910292480, 57982058496⟩ :=
  @joinChecked ⟨-66571993088, 0, 14216341749, -347892350976, 0⟩ ⟨-64424509440, 7108170874, 28432683499, -289910292480, 57982058496⟩ 2 21324512624 box281_2 box281_3

private theorem box281_5 : Covered ⟨-66571993088, 7108170874, 14216341749, -347892350976, 0⟩ ⟨-64424509440, 14216341749, 21324512624, -289910292480, 57982058496⟩ :=
  Cache.leaf 231485753 (-6835538937) [arc789,arc966,arc974,arc1266,arc1644,arc1655,arc1883,arc1960,arc1914,arc2575,arc1246,arc38,arc47,arc24,arc177,arc139,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc110,arc100,arc60,arc146,arc1827,arc409,arc433,arc423,arc396,arc414,arc408,arc358,arc379,arc384,arc274,arc306,arc324,arc251,arc295,arc304,arc265,arc315,arc347,arc303,arc377,arc440,arc463,arc561,arc613,arc4402,arc3632,arc348,arc219,arc480,arc6,arc21,arc89,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc1,arc3,arc3803,arc901,arc962,arc178,arc44,arc109,arc13,arc25,arc123,arc87,arc119,arc32,arc58,arc53,arc79,arc130,arc458,arc606,arc427,arc467,arc436,arc535,arc576,arc538,arc640,arc670,arc644,arc741,arc838,arc766] (by decide +kernel)

private theorem box281_6 : Covered ⟨-66571993088, 7108170874, 21324512624, -347892350976, 0⟩ ⟨-64424509440, 14216341749, 28432683499, -289910292480, 57982058496⟩ :=
  Cache.leaf 221073247 (-6707269375) [arc93,arc1246,arc38,arc47,arc24,arc177,arc139,arc8,arc48,arc11,arc18,arc439,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc110,arc100,arc60,arc30,arc222,arc226,arc219,arc480,arc6,arc21,arc89,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc1,arc3,arc438,arc1395,arc1997,arc3138,arc1106,arc1083,arc1073,arc900,arc952,arc937,arc930,arc1014,arc1025,arc1004,arc1039,arc1136,arc1178,arc1365,arc1483,arc1513,arc3423,arc2097,arc1159,arc540,arc178,arc44,arc109,arc13,arc25,arc123,arc87,arc119,arc32,arc58,arc53,arc79,arc130,arc325] (by decide +kernel)

private theorem box281_7 : Covered ⟨-66571993088, 7108170874, 14216341749, -347892350976, 0⟩ ⟨-64424509440, 14216341749, 28432683499, -289910292480, 57982058496⟩ :=
  @joinChecked ⟨-66571993088, 7108170874, 14216341749, -347892350976, 0⟩ ⟨-64424509440, 14216341749, 28432683499, -289910292480, 57982058496⟩ 2 21324512624 box281_5 box281_6

private theorem box281_8 : Covered ⟨-66571993088, 0, 14216341749, -347892350976, 0⟩ ⟨-64424509440, 14216341749, 28432683499, -289910292480, 57982058496⟩ :=
  @joinChecked ⟨-66571993088, 0, 14216341749, -347892350976, 0⟩ ⟨-64424509440, 14216341749, 28432683499, -289910292480, 57982058496⟩ 1 7108170874 box281_4 box281_7

theorem part281 : Covered ⟨-66571993088, 0, 14216341749, -347892350976, 0⟩ ⟨-64424509440, 14216341749, 28432683499, -289910292480, 57982058496⟩ := box281_8

end C57a.Bloch
