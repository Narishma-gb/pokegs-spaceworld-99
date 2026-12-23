; \1 Label
; \2 Label address
MACRO? dr
	IF BANK(@) == 0
		DEF inc_start = @
	ELSE
		DEF inc_start = @ - $4000
	ENDC

	DEF bank_start = BANK(@) * $4000
	DEF inc_size = (\2) - @

	ASSERT FATAL, inc_size + inc_start <= $4000, "Bank overflow: \1"
	ASSERT FATAL, inc_size >= 0, "Negative binary INCLUDE: \1"

	IF DEF(_GOLD)
		INCBIN "baserom_sw99_g.bin", bank_start + inc_start, inc_size
	ELIF DEF(_SILVER)
		INCBIN "baserom_sw99_s.bin", bank_start + inc_start, inc_size
	ENDC
	\1::
ENDM

; G/S label offset, in places where the ROMs diverge
MACRO set_gs_diff
	IF DEF(_GOLD)
		DEF gs_diff = \1
	ELIF DEF(_SILVER)
		DEF gs_diff = 0
	ENDC
ENDM

MACRO drd
	dr \1, (\2) + gs_diff
ENDM

; StdScripts
MACRO drs
	dr \1StdScript, (\2) * 3 + $4000
ENDM

; Phone scripts
MACRO drc
	dr \1CalleeScript, \2
	dr \1CallerScript, \3
ENDM


EXPORT DEF Predef42          EQU $54ff
EXPORT DEF HiddenPowerDamage EQU $7bf5

EXPORT DEF SCENE_NEWBARKTOWN_NOOP EQU 1

INCLUDE "main.asm"

SECTION "rom58", ROMX[$4000], BANK[58]
; ROM $3a : $E8000 - $EBFFF
LoadMusicByte::

	dr _InitSound, $4000
	dr _UpdateSound, $4080
	dr _PlayMusic, $4b43
	dr _PlayCry, $4b80
	dr _PlaySFX, $4c0b
	dr PlayStereoSFX, $4ca6
	dr ClearChannels, $4fd2
	dr PlayTrainerEncounterMusic, $4ff3


;SECTION "rom59", ROMX[$4000], BANK[59]
; ROM $3b : $EC000 - $EFFFF


SECTION "rom60", ROMX[$4000], BANK[60]
; ROM $3c : $F0000 - $F3FFF

	dr PokemonCries, $66c5


;SECTION "rom61", ROMX[$4000], BANK[61]
; ROM $3d : $F4000 - $F7FFF


SECTION "rom63", ROMX[$4000], BANK[63]
; ROM $3f : $FC000 - $FFFFF

	dr FightDebugMenu, $4001
	dr _AnimateTileset, $4003
	dr Tileset0Anim, $401e
TilesetJohtoModernAnim::
TilesetKantoAnim::
TilesetParkAnim::
	dr TilesetJohtoAnim, $404a
	dr TilesetPortAnim, $40aa
	dr TilesetEliteFourRoomAnim, $40d6
	dr TilesetCaveAnim, $415e
TilesetDarkCaveAnim::
	dr TilesetIcePathAnim, $41aa
	dr TilesetTowerAnim, $41f6
	dr TilesetHouseAnim, $425e
TilesetPlayersHouseAnim::
TilesetPokecenterAnim::
TilesetGateAnim::
TilesetLabAnim::
TilesetFacilityAnim::
TilesetMartAnim::
TilesetMansionAnim::
TilesetGameCornerAnim::
TilesetTraditionalHouseAnim::
TilesetTrainStationAnim::
TilesetChampionsRoomAnim::
TilesetLighthouseAnim::
TilesetPlayersRoomAnim::
TilesetRuinsOfAlphAnim::
TilesetRadioTowerAnim::
TilesetUndergroundAnim::
	dr NPCTrade, $497e
	dr MomTriesToBuySomething, $4eca
