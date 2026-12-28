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


EXPORT DEF Predef42          EQU $54ff
EXPORT DEF HiddenPowerDamage EQU $7bf5

EXPORT DEF SCENE_NEWBARKTOWN_NOOP EQU 1

INCLUDE "main.asm"

SECTION "rom58", ROMX[$5169], BANK[58]
; ROM $3a : $E8000 - $EBFFF

	dr Cries, $5169
	dr SFX, $522f


SECTION "rom60", ROMX[$4000], BANK[60]
; ROM $3c : $F0000 - $F3FFF

	dr Music_Route30, $4000
	dr Music_VioletCity, $42f4
	dr Music_Route29, $465c
	dr Music_HallOfFame, $4895
	dr Music_HealPokemon, $4915
	dr PokemonCries, $66c5


SECTION "rom61", ROMX[$4000], BANK[61]
; ROM $3d : $F4000 - $F7FFF

	dr Music_ViridianCity, $4000
	dr Music_CeladonCity, $4309
	dr Music_WildPokemonVictory, $44c2
	dr Music_SuccessfulCapture, $45a8
	dr Music_GymLeaderVictory, $45d2
	dr Music_MtMoonSquare, $47b7
	dr Music_Gym, $4850
	dr Music_PalletTown, $4a0f
	dr Music_ProfOaksPokemonTalk, $4b77
	dr Music_ProfOak, $4d16
	dr Music_LookRival, $4ef1
	dr Music_AfterTheRivalFight, $5099
	dr Music_Surf, $50f6
	dr Music_PokemonTower_Red, $544e
	dr Music_Credits_Red, $5678
	dr Music_AzaleaTown, $5abf
	dr Music_CherrygroveCity, $5db3
	dr Music_Bicycle2, $5f10
	dr Music_UnionCave, $615f
	dr Music_JohtoWildBattle, $62c4
	dr Music_JohtoWildBattleNight, $6572
	dr Music_JohtoTrainerBattle, $65ac
	dr Music_LookYoungster, $6bd9
	dr Music_TinTower, $6d21
	dr Music_SproutTower, $6e58
	dr Music_BurnedTower, $6f68
	dr Music_Mom, $70bb
	dr Music_VictoryRoad, $7137
	dr Music_PokemonLullaby, $723e
	dr Music_PokemonMarch, $72e8
	dr Music_GoldSilverOpening, $74ff
	dr Music_GoldSilverOpening2, $77b2
	dr Music_LookHiker, $78bb
	dr Music_LookRocket, $792d
	dr Music_RocketTheme, $7aec
	dr Music_MainMenu, $7d76
	dr Music_PokeFluteChannel, $7e32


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
