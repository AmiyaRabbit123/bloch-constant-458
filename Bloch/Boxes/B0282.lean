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
public import Bloch.Tiles.T015
public import Bloch.Tiles.T019
public import Bloch.Tiles.T020

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 3 covered, 0 excluded, 308 arcs.
private theorem box282_0 : Covered ⟨-68719476736, 0, 14216341749, -289910292480, 0⟩ ⟨-66571993088, 7108170874, 28432683499, -231928233984, 57982058496⟩ :=
  Cache.leaf 156483480 (-7064790376) [arc789,arc966,arc974,arc1266,arc1644,arc1655,arc3633,arc2575,arc263,arc38,arc261,arc24,arc50,arc139,arc8,arc48,arc11,arc18,arc439,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc62,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc197,arc30,arc7352,arc6094,arc219,arc480,arc6,arc21,arc89,arc15,arc1358,arc0,arc3225,arc12,arc4,arc16,arc1,arc1468,arc4277,arc5243,arc7859,arc1759,arc1440,arc1295,arc1227,arc1106,arc1083,arc1073,arc900,arc952,arc937,arc930,arc1014,arc1025,arc1004,arc1039,arc1136,arc1178,arc1365,arc1483,arc3685,arc1159,arc540,arc178,arc44,arc109,arc13,arc4908,arc41,arc74,arc119,arc32,arc58,arc53,arc103,arc130,arc458,arc1291,arc1860,arc2947,arc353,arc385,arc354,arc427,arc467,arc436,arc535,arc576,arc538,arc640,arc670,arc644,arc741,arc838,arc766] (by decide +kernel)

private theorem box282_1 : Covered ⟨-68719476736, 7108170874, 14216341749, -289910292480, 0⟩ ⟨-66571993088, 14216341749, 28432683499, -231928233984, 57982058496⟩ :=
  Cache.leaf 243884035 (-7012906724) [arc93,arc263,arc38,arc261,arc24,arc50,arc139,arc8,arc48,arc11,arc18,arc439,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc62,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc60,arc1137,arc217,arc274,arc306,arc324,arc251,arc295,arc304,arc265,arc315,arc347,arc303,arc377,arc440,arc463,arc561,arc613,arc707,arc861,arc2878,arc348,arc219,arc480,arc6,arc21,arc89,arc15,arc1358,arc0,arc3225,arc12,arc4,arc16,arc1,arc3,arc438,arc1395,arc1295,arc1227,arc1106,arc1083,arc1073,arc900,arc952,arc937,arc930,arc1014,arc1025,arc1004,arc1039,arc1136,arc1178,arc1365,arc1483,arc1513,arc1721,arc1947,arc2049,arc3310,arc2239,arc540,arc178,arc44,arc109,arc13,arc4908,arc41,arc74,arc119,arc32,arc58,arc53,arc79,arc130,arc325] (by decide +kernel)

private theorem box282_2 : Covered ⟨-68719476736, 0, 14216341749, -289910292480, 0⟩ ⟨-66571993088, 14216341749, 28432683499, -231928233984, 57982058496⟩ :=
  @joinChecked ⟨-68719476736, 0, 14216341749, -289910292480, 0⟩ ⟨-66571993088, 14216341749, 28432683499, -231928233984, 57982058496⟩ 1 7108170874 box282_0 box282_1

private theorem box282_3 : Covered ⟨-66571993088, 0, 14216341749, -289910292480, 0⟩ ⟨-64424509440, 14216341749, 28432683499, -231928233984, 57982058496⟩ :=
  Cache.leaf 202712567 (-6872648414) [arc93,arc263,arc38,arc261,arc24,arc50,arc139,arc8,arc48,arc11,arc18,arc439,arc36,arc26,arc131,arc64,arc85,arc2,arc42,arc62,arc7,arc14,arc19,arc31,arc72,arc28,arc34,arc162,arc100,arc60,arc30,arc114,arc219,arc480,arc6,arc21,arc89,arc15,arc1358,arc0,arc3225,arc12,arc4,arc16,arc1,arc628,arc1758,arc1409,arc2542,arc4906,arc2177,arc1988,arc1759,arc1440,arc1295,arc1227,arc1106,arc1083,arc1073,arc900,arc952,arc937,arc930,arc1014,arc1025,arc1004,arc1039,arc1136,arc1178,arc1365,arc1483,arc1513,arc1721,arc1947,arc2049,arc3310,arc2239,arc540,arc178,arc44,arc109,arc13,arc4908,arc123,arc74,arc119,arc32,arc58,arc53,arc103,arc130,arc325] (by decide +kernel)

private theorem box282_4 : Covered ⟨-68719476736, 0, 14216341749, -289910292480, 0⟩ ⟨-64424509440, 14216341749, 28432683499, -231928233984, 57982058496⟩ :=
  @joinChecked ⟨-68719476736, 0, 14216341749, -289910292480, 0⟩ ⟨-64424509440, 14216341749, 28432683499, -231928233984, 57982058496⟩ 0 (-66571993088) box282_2 box282_3

theorem part282 : Covered ⟨-68719476736, 0, 14216341749, -289910292480, 0⟩ ⟨-64424509440, 14216341749, 28432683499, -231928233984, 57982058496⟩ := box282_4

end C57a.Bloch
