module

public import Bloch.Composition
public import Bloch.Tiles.T000
public import Bloch.Tiles.T001
public import Bloch.Tiles.T002
public import Bloch.Tiles.T003
public import Bloch.Tiles.T004
public import Bloch.Tiles.T005
public import Bloch.Tiles.T007
public import Bloch.Tiles.T008
public import Bloch.Tiles.T009
public import Bloch.Tiles.T018

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 4 covered, 0 excluded, 351 arcs.
private theorem box193_0 : Covered ⟨-68719476736, 7108170874, 0, -326149079040, 0⟩ ⟨-68182605824, 8885213592, 1777042718, -318901321728, 7247757312⟩ :=
  Cache.leaf 158593905 (-7659597521) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc110,arc100,arc60,arc30,arc175,arc1111,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc1,arc628,arc2140,arc1086,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc1379,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc458,arc1291,arc1860,arc2947,arc353,arc385,arc354,arc427,arc467,arc436,arc535,arc2203,arc281] (by decide +kernel)

private theorem box193_1 : Covered ⟨-68719476736, 8885213592, 0, -326149079040, 0⟩ ⟨-68182605824, 10662256311, 1777042718, -318901321728, 7247757312⟩ :=
  Cache.leaf 184941645 (-7646178362) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc20,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc110,arc100,arc60,arc30,arc509,arc251,arc295,arc304,arc265,arc315,arc1958,arc3802,arc1512,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc10,arc0,arc9,arc12,arc4,arc16,arc1,arc3,arc1373,arc1610,arc2205,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc1976,arc999,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc458,arc1158,arc712,arc148] (by decide +kernel)

private theorem box193_2 : Covered ⟨-68719476736, 7108170874, 0, -326149079040, 0⟩ ⟨-68182605824, 10662256311, 1777042718, -318901321728, 7247757312⟩ :=
  @joinChecked ⟨-68719476736, 7108170874, 0, -326149079040, 0⟩ ⟨-68182605824, 10662256311, 1777042718, -318901321728, 7247757312⟩ 1 8885213592 box193_0 box193_1

private theorem box193_3 : Covered ⟨-68719476736, 7108170874, 0, -326149079040, 7247757312⟩ ⟨-68182605824, 8885213592, 1777042718, -318901321728, 14495514624⟩ :=
  Cache.leaf 185317689 (-7647869881) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc104,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc110,arc100,arc197,arc30,arc175,arc1111,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc12,arc4,arc16,arc271,arc3,arc1373,arc1002,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc844,arc999,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc458,arc1158,arc1454,arc2165,arc354,arc427,arc467,arc436,arc535,arc576,arc538,arc281] (by decide +kernel)

private theorem box193_4 : Covered ⟨-68719476736, 8885213592, 0, -326149079040, 7247757312⟩ ⟨-68182605824, 10662256311, 1777042718, -318901321728, 14495514624⟩ :=
  Cache.leaf 206097097 (-7636723528) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc104,arc2,arc42,arc5,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc110,arc100,arc60,arc30,arc175,arc265,arc315,arc347,arc303,arc7112,arc1402,arc1380,arc348,arc78,arc33,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc12,arc4,arc16,arc271,arc3,arc438,arc1395,arc1997,arc3138,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc844,arc999,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc1504,arc148] (by decide +kernel)

private theorem box193_5 : Covered ⟨-68719476736, 7108170874, 0, -326149079040, 7247757312⟩ ⟨-68182605824, 10662256311, 1777042718, -318901321728, 14495514624⟩ :=
  @joinChecked ⟨-68719476736, 7108170874, 0, -326149079040, 7247757312⟩ ⟨-68182605824, 10662256311, 1777042718, -318901321728, 14495514624⟩ 1 8885213592 box193_3 box193_4

private theorem box193_6 : Covered ⟨-68719476736, 7108170874, 0, -326149079040, 0⟩ ⟨-68182605824, 10662256311, 1777042718, -318901321728, 14495514624⟩ :=
  @joinChecked ⟨-68719476736, 7108170874, 0, -326149079040, 0⟩ ⟨-68182605824, 10662256311, 1777042718, -318901321728, 14495514624⟩ 4 7247757312 box193_2 box193_5

theorem part193 : Covered ⟨-68719476736, 7108170874, 0, -326149079040, 0⟩ ⟨-68182605824, 10662256311, 1777042718, -318901321728, 14495514624⟩ := box193_6

end C57a.Bloch
