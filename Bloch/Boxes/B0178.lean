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
public import Bloch.Tiles.T012
public import Bloch.Tiles.T045

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 4 covered, 0 excluded, 375 arcs.
private theorem box178_0 : Covered ⟨-68719476736, 3554085437, 0, -326149079040, 0⟩ ⟨-68182605824, 5331128155, 1777042718, -318901321728, 7247757312⟩ :=
  Cache.leaf 94863532 (-7674086887) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc987,arc1111,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc271,arc732,arc1591,arc4015,arc1409,arc278,arc259,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc449,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc458,arc1291,arc1860,arc2947,arc353,arc385,arc354,arc427,arc467,arc436,arc535,arc576,arc538,arc281] (by decide +kernel)

private theorem box178_1 : Covered ⟨-68719476736, 5331128155, 0, -326149079040, 0⟩ ⟨-68182605824, 7108170874, 1777042718, -318901321728, 7247757312⟩ :=
  Cache.leaf 124325517 (-7666335575) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc509,arc251,arc295,arc985,arc1089,arc1243,arc1837,arc3136,arc1512,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc271,arc732,arc1591,arc4015,arc1409,arc2542,arc259,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc1379,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc458,arc1158,arc712,arc148] (by decide +kernel)

private theorem box178_2 : Covered ⟨-68719476736, 3554085437, 0, -326149079040, 0⟩ ⟨-68182605824, 7108170874, 1777042718, -318901321728, 7247757312⟩ :=
  @joinChecked ⟨-68719476736, 3554085437, 0, -326149079040, 0⟩ ⟨-68182605824, 7108170874, 1777042718, -318901321728, 7247757312⟩ 1 5331128155 box178_0 box178_1

private theorem box178_3 : Covered ⟨-68719476736, 3554085437, 0, -326149079040, 7247757312⟩ ⟨-68182605824, 5331128155, 1777042718, -318901321728, 14495514624⟩ :=
  Cache.leaf 121953926 (-7666270279) [arc420,arc316,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc104,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc175,arc1111,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc12,arc4,arc16,arc271,arc732,arc1758,arc1409,arc17287,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc1976,arc999,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc458,arc1158,arc1454,arc2165,arc354,arc427,arc467,arc436,arc535,arc576,arc538,arc640,arc3160,arc1220] (by decide +kernel)

private theorem box178_4 : Covered ⟨-68719476736, 5331128155, 0, -326149079040, 7247757312⟩ ⟨-68182605824, 7108170874, 1777042718, -318901321728, 14495514624⟩ :=
  Cache.leaf 149797178 (-7657902974) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc104,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc110,arc100,arc197,arc30,arc509,arc251,arc295,arc304,arc265,arc1243,arc1837,arc2191,arc3682,arc1402,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc12,arc4,arc16,arc271,arc628,arc2140,arc1409,arc2542,arc4906,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc844,arc999,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc458,arc1158,arc712,arc708,arc281] (by decide +kernel)

private theorem box178_5 : Covered ⟨-68719476736, 3554085437, 0, -326149079040, 7247757312⟩ ⟨-68182605824, 7108170874, 1777042718, -318901321728, 14495514624⟩ :=
  @joinChecked ⟨-68719476736, 3554085437, 0, -326149079040, 7247757312⟩ ⟨-68182605824, 7108170874, 1777042718, -318901321728, 14495514624⟩ 1 5331128155 box178_3 box178_4

private theorem box178_6 : Covered ⟨-68719476736, 3554085437, 0, -326149079040, 0⟩ ⟨-68182605824, 7108170874, 1777042718, -318901321728, 14495514624⟩ :=
  @joinChecked ⟨-68719476736, 3554085437, 0, -326149079040, 0⟩ ⟨-68182605824, 7108170874, 1777042718, -318901321728, 14495514624⟩ 4 7247757312 box178_2 box178_5

theorem part178 : Covered ⟨-68719476736, 3554085437, 0, -326149079040, 0⟩ ⟨-68182605824, 7108170874, 1777042718, -318901321728, 14495514624⟩ := box178_6

end C57a.Bloch
