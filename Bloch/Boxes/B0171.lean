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

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 4 covered, 0 excluded, 381 arcs.
private theorem box171_0 : Covered ⟨-68719476736, 0, 0, -326149079040, 14495514624⟩ ⟨-68182605824, 1777042718, 1777042718, -318901321728, 21743271936⟩ :=
  Cache.leaf 85553222 (-7674125095) [arc420,arc316,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc126,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc987,arc1111,arc69,arc78,arc33,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc94,arc4,arc16,arc271,arc732,arc1591,arc4015,arc1409,arc2542,arc4906,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc5345,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc458,arc1158,arc1454,arc2165,arc3957,arc427,arc467,arc436,arc535,arc576,arc538,arc640,arc670,arc644,arc1220] (by decide +kernel)

private theorem box171_1 : Covered ⟨-68719476736, 1777042718, 0, -326149079040, 14495514624⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 21743271936⟩ :=
  Cache.leaf 110876061 (-7667372690) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc126,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc509,arc251,arc295,arc304,arc1089,arc1243,arc1837,arc2191,arc2761,arc1402,arc1380,arc348,arc78,arc33,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc94,arc4,arc16,arc271,arc732,arc1591,arc4015,arc1409,arc2542,arc4906,arc225,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc844,arc999,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc375,arc148] (by decide +kernel)

private theorem box171_2 : Covered ⟨-68719476736, 0, 0, -326149079040, 14495514624⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 21743271936⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -326149079040, 14495514624⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 21743271936⟩ 1 1777042718 box171_0 box171_1

private theorem box171_3 : Covered ⟨-68719476736, 0, 0, -326149079040, 21743271936⟩ ⟨-68182605824, 1777042718, 1777042718, -318901321728, 28991029248⟩ :=
  Cache.leaf 109866463 (-7664511123) [arc420,arc316,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc126,arc72,arc28,arc34,arc110,arc100,arc197,arc30,arc175,arc3592,arc3478,arc1380,arc348,arc78,arc480,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc94,arc4,arc16,arc271,arc732,arc1758,arc4277,arc5243,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc844,arc1152,arc135,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc458,arc3307,arc1654,arc2446,arc436,arc535,arc576,arc538,arc640,arc670,arc644,arc741,arc3684] (by decide +kernel)

private theorem box171_4 : Covered ⟨-68719476736, 1777042718, 0, -326149079040, 21743271936⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 28991029248⟩ :=
  Cache.leaf 139985109 (-7655794361) [arc93,arc71,arc38,arc47,arc24,arc50,arc23,arc8,arc48,arc11,arc18,arc77,arc36,arc26,arc99,arc64,arc85,arc2,arc42,arc5,arc7,arc14,arc19,arc126,arc72,arc28,arc34,arc110,arc100,arc197,arc30,arc175,arc265,arc315,arc1837,arc2191,arc2761,arc3737,arc4404,arc2320,arc946,arc348,arc78,arc480,arc6,arc21,arc27,arc15,arc68,arc0,arc9,arc94,arc4,arc16,arc271,arc628,arc2140,arc1409,arc2542,arc4906,arc5243,arc235,arc230,arc220,arc238,arc236,arc250,arc282,arc288,arc339,arc450,arc512,arc636,arc844,arc1152,arc1986,arc1582,arc595,arc39,arc44,arc29,arc13,arc25,arc41,arc87,arc40,arc32,arc58,arc53,arc79,arc130,arc375,arc1654,arc1984,arc687,arc281] (by decide +kernel)

private theorem box171_5 : Covered ⟨-68719476736, 0, 0, -326149079040, 21743271936⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 28991029248⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -326149079040, 21743271936⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 28991029248⟩ 1 1777042718 box171_3 box171_4

private theorem box171_6 : Covered ⟨-68719476736, 0, 0, -326149079040, 14495514624⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 28991029248⟩ :=
  @joinChecked ⟨-68719476736, 0, 0, -326149079040, 14495514624⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 28991029248⟩ 4 21743271936 box171_2 box171_5

theorem part171 : Covered ⟨-68719476736, 0, 0, -326149079040, 14495514624⟩ ⟨-68182605824, 3554085437, 1777042718, -318901321728, 28991029248⟩ := box171_6

end C57a.Bloch
