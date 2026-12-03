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


EXPORT DEF DummyPredef2F     EQU $4000
EXPORT DEF HiddenPowerDamage EQU $7bf5

EXPORT DEF SCENE_AZALEATOWN_RIVAL_BATTLE         EQU 1
EXPORT DEF SCENE_BURNEDTOWER1F_FIREBREATHER_DICK EQU 1
EXPORT DEF SCENE_NEWBARKTOWN_NOOP                EQU 1
EXPORT DEF SCENE_ROUTE29_CATCH_TUTORIAL          EQU 1
EXPORT DEF SCENE_ROUTE32_OFFER_SLOWPOKETAIL      EQU 1

INCLUDE "main.asm"

SECTION "rom37", ROMX[$4000], BANK[37]
; ROM $25 : $94000 - $97FFF

	dr MapScenes, $4000
	dr MapGroupPointers, $40e5


;SECTION "rom41", ROMX[$4000], BANK[41]
; ROM $29 : $A4000 - $A7FFF


;SECTION "rom42", ROMX[$4000], BANK[42]
; ROM $2a : $A8000 - $ABFFF


;SECTION "rom43", ROMX[$4000], BANK[43]
; ROM $2b : $AC000 - $AFFFF


;SECTION "rom44", ROMX[$4000], BANK[44]
; ROM $2c : $B0000 - $B3FFF


SECTION "rom45", ROMX[$4000], BANK[45]
; ROM $2d : $B4000 - $B7FFF

	dr Predef42, $54ff


SECTION "rom46", ROMX[$6300], BANK[46]
; ROM $2e : $B8000 - $BBFFF

	dr CheckForHiddenItems, $6300
	dr TreeMonEncounter, $6378
	dr RockMonEncounter, $63a1
	dr _CheckPokerus, $65bd
	dr CheckForLuckyNumberWinners, $65d7
	dr PrintTodaysLuckyNumber, $6754
	dr CheckPartyFullAfterContest, $6766
	dr GiveANickname_YesNo, $6877
	dr PlayRadioShow, $689d
	dr ReadPartyMonMail, $7507
	dr ReadAnyMail, $7515
	dr ItemIsMail, $7fd4


SECTION "rom47", ROMX[$4000], BANK[47]
; ROM $2f : $BC000 - $BFFFF

	dr WateredWeirdTreeScript, $587d


SECTION "rom50", ROMX[$4000], BANK[50]
; ROM $32 : $C8000 - $CBFFF
BattleAnimations::
	dr LoadPoisonBGPals, $7c2f


SECTION "rom51", ROMX[$4000], BANK[51]
; ROM $33 : $CC000 - $CFFFF
ClearBattleAnims::
BattleAnimCommands::
	dr DummyPredef38, $4000
	dr DummyPredef39, $4000
	dr PlayBattleAnim, $4001
	dr BattleAnimCmd_RaiseSub, $44cc
	dr BattleAnimCmd_MinimizeOpp, $4551
	dr BattleAnim_Sine_e, $6561


;SECTION "rom52", ROMX[$4000], BANK[52]
; ROM $34 : $D0000 - $D3FFF


;SECTION "rom53", ROMX[$4000], BANK[53]
; ROM $35 : $D4000 - $D7FFF


SECTION "rom54", ROMX[$4000], BANK[54]
; ROM $36 : $D8000 - $DBFFF
StdScripts::
	drs PokecenterNurseScript, $0
	drs DifficultBookshelfScript, $1
	drs PictureBookshelfScript, $2
	drs MagazineBookshelfScript, $3
	drs TeamRocketOathScript, $4
	drs IncenseBurnerScript, $5
	drs MerchandiseShelfScript, $6
	drs TownMapScript, $7
	drs WindowScript, $8
	drs TVScript, $9
	drs Radio1Script, $b
	drs Radio2Script, $c
	drs TrashCanScript, $d
	drs StrengthBoulderScript, $e
	drs SmashRockScript, $f
	drs GoldenrodRocketsScript, $12
	drs RadioTowerRocketsScript, $13
	drs ElevatorButtonScript, $14
	drs DayToTextScript, $15
	drs BugContestResultsWarpScript, $16
	drs BugContestResultsScript, $17
	drs InitializeEventsScript, $18
	drs AskNumber1MScript, $19
	drs AskNumber2MScript, $1a
	drs RegisteredNumberMScript, $1b
	drs NumberAcceptedMScript, $1c
	drs NumberDeclinedMScript, $1d
	drs PhoneFullMScript, $1e
	drs RematchMScript, $1f
	drs AskNumber1FScript, $20
	drs AskNumber2FScript, $21
	drs RegisteredNumberFScript, $22
	drs NumberAcceptedFScript, $23
	drs NumberDeclinedFScript, $24
	drs PhoneFullFScript, $25
	drs RematchFScript, $26
	drs GymStatue1Script, $27
	drs GymStatue2Script, $28
	drs ReceiveItemScript, $29
	drs ReceiveTogepiEggScript, $2a
	drs PCScript, $2b
	drs GameCornerCoinVendorScript, $2c
	dr UnusedPhoneScript, $4c2b
	dr MomPhoneCalleeScript, $4c35
	dr MomPhoneLectureScript, $4d44
	drc BillPhone, $4d57, $4d92
	drc ElmPhone, $4d97, $4e01
	drc JackPhone, $4e4a, $4e54
	drc BeverlyPhone, $4e6f, $4e79
	drc HueyPhone, $4e94, $4e9e
	drc GavenPhone, $4eb9, $4ec3
	drc BethPhone, $4ee5, $4eef
	drc JosePhone, $4f11, $4f1b
	drc ReenaPhone, $4f44, $4f4e
	drc JoeyPhone, $4f70, $4f7a
	drc WadePhone, $4fa2, $4fc7
	drc RalphPhone, $500a, $5014
	drc LizPhone, $5058, $5062
	drc AnthonyPhone, $508a, $5094
	drc ToddPhone, $50d6, $50e0
	drc GinaPhone, $5108, $5118
	drc IrwinPhone, $5146, $5156
	drc ArniePhone, $517e, $5188
	drc AlanPhone, $51c4, $51ce
	drc DanaPhone, $51f0, $51fa
	drc ChadPhone, $521c, $5226
	drc DerekPhone, $5262, $5287
	drc ChrisPhone, $52c4, $52ce
	drc BrentPhone, $52f0, $52fa
	drc TiffanyPhone, $5323, $532d
	drc VancePhone, $5356, $5360
	drc WiltonPhone, $5382, $538c
	drc KenjiPhone, $53ca, $53d4
	drc ParryPhone, $53f6, $5400
	drc ErinPhone, $543c, $5446
	dr BikeShopPhoneCallerScript, $566b


;SECTION "rom55", ROMX[$4000], BANK[55]
; ROM $37 : $DC000 - $DFFFF


SECTION "rom56", ROMX[$4000], BANK[56]
; ROM $38 : $E0000 - $E3FFF

	dr AnimateUnusedPikachu, $4000
	dr _Diploma, $4002
	dr PlaceDiplomaOnScreen, $4009
	dr PrintDiplomaPage2, $40e1
	dr RotateUnownFrontpic, $46b9
	dr UnusedCursor_InterpretJoypad_AnimateCursor, $47a6
	dr _CardFlip, $47a7
	dr _UnownPuzzle, $587f
	dr _MemoryGame, $6564
	dr MemoryGame_InterpretJoypad_AnimateCursor, $68b0
	dr _DepositPKMN, $6aa0
	dr _WithdrawPKMN, $6c6b
	dr _MovePKMNWithoutMail, $6e38
	dr StatsScreenDPad, $7645
	dr _ChangeBox, $7ba6


SECTION "rom57", ROMX[$4000], BANK[57]
; ROM $39 : $E4000 - $E7FFF

	dr CopyrightGFX, $4000
	dr TitleScreenGFX2, $41a0
	set_gs_diff $40
	drd TitleScreenGFX3, $41e0
	set_gs_diff $1b8
	drd TitleScreenGFX1, $4410
	set_gs_diff $180
	drd TitleScreenTilemap, $497c
	set_gs_diff $17a
	drd _Option, $4a35
	drd SplashScreen, $4d8e
	drd GameFreakPresents_UpdateLogoPal, $4f06
	drd GoldSilverIntro, $5097


SECTION "rom58", ROMX[$4000], BANK[58]
; ROM $3a : $E8000 - $EBFFF
LoadMusicByte::

	dr _InitSound, $4000
	dr _UpdateSound, $4080
	dr _PlayMusic, $4b43
	dr _PlayCry, $4b80
	dr _PlaySFX, $4c0b
	dr ClearChannels, $4fd2
	dr PlayTrainerEncounterMusic, $4ff3


;SECTION "rom59", ROMX[$4000], BANK[59]
; ROM $3b : $EC000 - $EFFFF


SECTION "rom60", ROMX[$4000], BANK[60]
; ROM $3c : $F0000 - $F3FFF

	dr PokemonCries, $66c5


;SECTION "rom61", ROMX[$4000], BANK[61]
; ROM $3d : $F4000 - $F7FFF


SECTION "rom62", ROMX[$4000], BANK[62]
; ROM $3e : $F8000 - $FBFFF

	dr _LoadStandardFont, $4000
	dr _LoadFontsExtra, $400c
	dr _LoadFontsBattleExtra, $4032
	dr LoadBattleFontsHPBar, $4066
	dr LoadHPBar, $4081
	dr StatsScreen_LoadFont, $40a6
	dr LoadStatsScreenPageTilesGFX, $40d9
	dr FontExtra, $40f2
	dr StatsScreenPageTilesGFX, $4aa2
	dr EnemyHPBarBorderGFX, $4bb2
	dr HPExpBarBorderGFX, $4bd2
	dr ExpBarGFX, $4c02
	dr TownMapGFX, $4c92
	dr Footprints, $519a
	dr UnownFont, $719a
	dr CollisionPermissionTable, $734a
	dr Shrink1Pic, $744a
	dr Shrink2Pic, $74da
	dr KantoMonSpecials, $751a
	dr _NameRater, $75b1
	dr PlaySlowCry, $7861
	dr NewPokedexEntry, $7895
	dr ConvertMon_2to1, $78ba
	dr ConvertMon_1to2, $78d1
	dr UpdateUnownDex, $79e1
	dr PrintUnownWord, $79f7
	dr CheckMagikarpLength, $7afb
	dr CalcMagikarpLength, $7bc9
	dr MagikarpHouseSign, $7c84
	dr GetFirstPokemonHappiness, $7cb3
	dr _DisappearUser, $7cdb
	dr _AppearUser, $7cf0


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
