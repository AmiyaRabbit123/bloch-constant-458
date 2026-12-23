module

public import Bloch.Composition
public import Bloch.Tiles.T000
public import Bloch.Tiles.T001
public import Bloch.Tiles.T002
public import Bloch.Tiles.T003
public import Bloch.Tiles.T005
public import Bloch.Tiles.T006
public import Bloch.Tiles.T007

@[expose] public section
namespace C57a.Bloch
set_option maxRecDepth 16000
set_option maxHeartbeats 0

-- 1 covered, 0 excluded, 60 arcs.
private theorem box679_0 : Covered ⟨-66571993088, 71081708748, 0, -173946175488, -28991029248⟩ ⟨-65498251264, 74635794185, 14216341749, -159450660864, 0⟩ :=
  Cache.leaf 958208175 (-6511430557) [arc1404,arc1923,arc398,arc424,arc959,arc139,arc468,arc239,arc173,arc158,arc138,arc117,arc67,arc35,arc17,arc20,arc2,arc645,arc62,arc541,arc913,arc141,arc31,arc86,arc133,arc82,arc56,arc245,arc60,arc30,arc114,arc578,arc37,arc122,arc21,arc89,arc270,arc268,arc619,arc322,arc12,arc4,arc16,arc1,arc3,arc51,arc359,arc2359,arc584,arc430,arc724,arc671,arc74,arc2605,arc127,arc669,arc404,arc392,arc1015,arc2883] (by decide +kernel)

theorem part679 : Covered ⟨-66571993088, 71081708748, 0, -173946175488, -28991029248⟩ ⟨-65498251264, 74635794185, 14216341749, -159450660864, 0⟩ := box679_0

end C57a.Bloch
