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
public import Bloch.Tiles.T010
public import Bloch.Tiles.T011
public import Bloch.Tiles.T012
public import Bloch.Tiles.T013
public import Bloch.Tiles.T014
public import Bloch.Tiles.T016
public import Bloch.Tiles.T017
public import Bloch.Tiles.T018
public import Bloch.Tiles.T021
public import Bloch.Tiles.T022

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 4 covered, 0 excluded, 374 arcs.
private theorem box206_0 : Covered ⟨-68719476736, 0, 0, -326149079040, 28991029248⟩ ⟨-68182605824, 1777042718, 1777042718, -318901321728, 36238786560⟩ :=
  Cache.leaf 138161771 (-7657846780) [arc2098,arc1105,arc316,arc1191,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc126,arc72,arc28,arc34,arc110,arc100,arc197,arc30,arc175,arc1111,arc8155,arc348,arc219,arc480,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc94,arc4,arc16,arc271,arc628,arc2140,arc4277,arc5243,arc2814,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc844,arc1152,arc6530,arc595,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc375,arc1654,arc2446,arc4087,arc535,arc576,arc538,arc640,arc670,arc644,arc741,arc838,arc766] (by decide +kernel)

private theorem box206_1 : Covered ⟨-68719476736, 0, 0, -326149079040, 36238786560⟩ ⟨-68182605824, 1777042718, 1777042718, -318901321728, 43486543872⟩ :=
  Cache.leaf 161592910 (-7644592875) [arc420,arc316,arc1191,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc126,arc72,arc28,arc34,arc110,arc862,arc197,arc30,arc175,arc265,arc315,arc347,arc303,arc8506,arc7113,arc5717,arc4143,arc2206,arc946,arc348,arc219,arc480,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc94,arc4,arc16,arc271,arc3,arc1373,arc4671,arc1395,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc844,arc1152,arc1564,arc2517,arc1327,arc595,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc227,arc375,arc1571,arc1897,arc3074,arc538,arc3228,arc1220] (by decide +kernel)

private theorem box206_2 : Covered ⟨-68719476736, 0, 0, -326149079040, 28991029248⟩ ⟨-68182605824, 1777042718, 1777042718, -318901321728, 43486543872⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -326149079040, 28991029248⟩ ⟨-68182605824, 1777042718, 1777042718, -318901321728, 43486543872⟩ 4 36238786560 box206_0 box206_1

private theorem box206_3 : Covered ⟨-68719476736, 1777042718, 0, -326149079040, 28991029248⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 36238786560⟩ :=
  Cache.leaf 170216425 (-7646510560) [arc420,arc316,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc126,arc72,arc28,arc34,arc110,arc100,arc197,arc30,arc175,arc1111,arc8155,arc348,arc219,arc480,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc94,arc4,arc16,arc271,arc3,arc438,arc220,arc3007,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc844,arc1152,arc1564,arc1582,arc595,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc375,arc1654,arc2446,arc4087,arc1897,arc576,arc538,arc640,arc670,arc644,arc741,arc838,arc766] (by decide +kernel)

private theorem box206_4 : Covered ⟨-68719476736, 1777042718, 0, -326149079040, 36238786560⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 43486543872⟩ :=
  Cache.leaf 191591101 (-7631023617) [arc420,arc316,arc1191,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc126,arc72,arc28,arc34,arc110,arc862,arc197,arc30,arc175,arc624,arc303,arc377,arc7113,arc6367,arc4143,arc2206,arc946,arc348,arc219,arc480,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc94,arc4,arc16,arc271,arc3,arc438,arc1077,arc1281,arc1881,arc288,arc339,arc450,arc512,arc636,arc844,arc1152,arc1564,arc2517,arc1327,arc595,arc516,arc178,arc44,arc29,arc13,arc25,arc41,arc87,arc119,arc32,arc58,arc53,arc79,arc227,arc375,arc1571,arc1897,arc3074,arc538,arc3228,arc1220] (by decide +kernel)

private theorem box206_5 : Covered ⟨-68719476736, 1777042718, 0, -326149079040, 28991029248⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 43486543872⟩ :=
  @joinChecked ⟨-68719476736, 1777042718, 0, -326149079040, 28991029248⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 43486543872⟩ 4 36238786560 box206_3 box206_4

private theorem box206_6 : Covered ⟨-68719476736, 0, 0, -326149079040, 28991029248⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 43486543872⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -326149079040, 28991029248⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 43486543872⟩ 1 1777042718 box206_2 box206_5

theorem part206 : Covered ⟨-68719476736, 0, 0, -326149079040, 28991029248⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 43486543872⟩ := box206_6

end C57a.Bloch
