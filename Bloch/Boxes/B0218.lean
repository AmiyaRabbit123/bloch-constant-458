module

public import Bloch.Composition
public import Bloch.Tiles.T000
public import Bloch.Tiles.T001
public import Bloch.Tiles.T002
public import Bloch.Tiles.T003
public import Bloch.Tiles.T004
public import Bloch.Tiles.T005
public import Bloch.Tiles.T006
public import Bloch.Tiles.T009
public import Bloch.Tiles.T010
public import Bloch.Tiles.T015
public import Bloch.Tiles.T032

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 4 covered, 0 excluded, 341 arcs.
private theorem box218_0 : Covered ⟨-68182605824, 3554085437, 0, -333396836352, 28991029248⟩ ⟨-67645734912, 5331128155, 3554085437, -318901321728, 36238786560⟩ :=
  Cache.leaf 195178052 (-7520795977) [arc2098,arc1105,arc316,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc126,arc72,arc28,arc34,arc110,arc627,arc197,arc30,arc175,arc624,arc1030,arc6092,arc946,arc348,arc219,arc480,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc94,arc4,arc16,arc271,arc3,arc438,arc1959,arc1344,arc450,arc512,arc636,arc844,arc1152,arc1564,arc1582,arc595,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc227,arc375,arc1654,arc2446,arc4087,arc1897,arc576,arc538,arc640,arc670,arc644,arc741,arc838,arc766] (by decide +kernel)

private theorem box218_1 : Covered ⟨-68182605824, 3554085437, 0, -333396836352, 36238786560⟩ ⟨-67645734912, 5331128155, 3554085437, -318901321728, 43486543872⟩ :=
  Cache.leaf 214881609 (-7506876179) [arc420,arc316,arc1191,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc126,arc72,arc28,arc34,arc110,arc627,arc197,arc30,arc175,arc624,arc303,arc377,arc440,arc463,arc4143,arc2206,arc946,arc348,arc219,arc480,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc94,arc4,arc16,arc271,arc3,arc438,arc1959,arc1344,arc1779,arc2628,arc636,arc844,arc1152,arc1004,arc1039,arc1327,arc595,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc119,arc32,arc58,arc53,arc79,arc227,arc375,arc1265,arc281] (by decide +kernel)

private theorem box218_2 : Covered ⟨-68182605824, 3554085437, 0, -333396836352, 28991029248⟩ ⟨-67645734912, 5331128155, 3554085437, -318901321728, 43486543872⟩ :=
  @joinChecked ⟨-68182605824, 3554085437, 0, -333396836352, 28991029248⟩ ⟨-67645734912, 5331128155, 3554085437, -318901321728, 43486543872⟩ 4 36238786560 box218_0 box218_1

private theorem box218_3 : Covered ⟨-68182605824, 5331128155, 0, -333396836352, 28991029248⟩ ⟨-67645734912, 7108170874, 3554085437, -318901321728, 36238786560⟩ :=
  Cache.leaf 223622450 (-7505572214) [arc420,arc316,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc126,arc72,arc28,arc34,arc110,arc627,arc197,arc30,arc175,arc284,arc463,arc2320,arc946,arc348,arc219,arc480,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc94,arc4,arc16,arc271,arc3,arc167,arc1344,arc12416,arc636,arc844,arc1025,arc1004,arc1582,arc595,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc119,arc32,arc58,arc53,arc79,arc227,arc375,arc1654,arc2446,arc4087,arc1897,arc576,arc538,arc640,arc670,arc644,arc741,arc3684] (by decide +kernel)

private theorem box218_4 : Covered ⟨-68182605824, 5331128155, 0, -333396836352, 36238786560⟩ ⟨-67645734912, 7108170874, 3554085437, -318901321728, 43486543872⟩ :=
  Cache.leaf 238977686 (-7498155113) [arc93,arc263,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc126,arc72,arc28,arc34,arc110,arc627,arc197,arc30,arc175,arc624,arc303,arc377,arc440,arc463,arc561,arc2206,arc946,arc348,arc219,arc480,arc6,arc21,arc27,arc204,arc68,arc0,arc9,arc94,arc4,arc16,arc271,arc3,arc167,arc1031,arc1131,arc1587,arc1025,arc1004,arc1039,arc1327,arc595,arc516,arc178,arc44,arc29,arc13,arc25,arc41,arc87,arc119,arc32,arc58,arc53,arc79,arc227,arc375,arc1265,arc281] (by decide +kernel)

private theorem box218_5 : Covered ⟨-68182605824, 5331128155, 0, -333396836352, 28991029248⟩ ⟨-67645734912, 7108170874, 3554085437, -318901321728, 43486543872⟩ :=
  @joinChecked ⟨-68182605824, 5331128155, 0, -333396836352, 28991029248⟩ ⟨-67645734912, 7108170874, 3554085437, -318901321728, 43486543872⟩ 4 36238786560 box218_3 box218_4

private theorem box218_6 : Covered ⟨-68182605824, 3554085437, 0, -333396836352, 28991029248⟩ ⟨-67645734912, 7108170874, 3554085437, -318901321728, 43486543872⟩ :=
  @joinChecked ⟨-68182605824, 3554085437, 0, -333396836352, 28991029248⟩ ⟨-67645734912, 7108170874, 3554085437, -318901321728, 43486543872⟩ 1 5331128155 box218_2 box218_5

theorem part218 : Covered ⟨-68182605824, 3554085437, 0, -333396836352, 28991029248⟩ ⟨-67645734912, 7108170874, 3554085437, -318901321728, 43486543872⟩ := box218_6

end C57a.Bloch
