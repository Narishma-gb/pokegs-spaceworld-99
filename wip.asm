; \1 Label
; \2 Label address
MACRO dr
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


EXPORT DEF EggPic        EQU $7e32
EXPORT DEF DummyPredef2F EQU $4000
EXPORT DEF EVENT_BUG_CATCHING_CONTESTANT_1A  EQU $6fd
EXPORT DEF EVENT_BUG_CATCHING_CONTESTANT_2A  EQU $6fe
EXPORT DEF EVENT_BUG_CATCHING_CONTESTANT_3A  EQU $6ff
EXPORT DEF EVENT_BUG_CATCHING_CONTESTANT_4A  EQU $700
EXPORT DEF EVENT_BUG_CATCHING_CONTESTANT_5A  EQU $701
EXPORT DEF EVENT_BUG_CATCHING_CONTESTANT_6A  EQU $702
EXPORT DEF EVENT_BUG_CATCHING_CONTESTANT_7A  EQU $703
EXPORT DEF EVENT_BUG_CATCHING_CONTESTANT_8A  EQU $704
EXPORT DEF EVENT_BUG_CATCHING_CONTESTANT_9A  EQU $705
EXPORT DEF EVENT_BUG_CATCHING_CONTESTANT_10A EQU $706

INCLUDE "main.asm"

SECTION "rom5", ROMX[$4000], BANK[5]
; ROM $05 : $14000 - $17FFF

	dr GetTimeOfDay, $4032
	dr StartClock, $4089
	dr ClockContinue, $40ae
	dr _InitTime, $40d1
	dr _UpdatePlayerSprite, $410e
	dr LoadStandingSpritesGFX, $411d
	dr LoadWalkingSpritesGFX, $412e
	dr RefreshSprites, $413f
	dr LoadUsedSpritesGFX, $41f8
	dr _DoesSpriteHaveFacings, $42e9
	dr _GetSpritePalette, $4306
	dr CheckWarpCollision, $49e4
	dr CheckDirectionalWarp, $49f9
	dr CheckWarpFacingDown, $4a10
	dr CheckCutCollision, $4a3f
	dr EmptyAllSRAMBanks, $4a64
	dr SaveMenu, $4a8a
	dr StartMoveMonWOMail_SaveGame, $4b98
	dr TryLoadSaveFile, $4e1c
	dr TryLoadSaveData, $4e78
	dr _LoadOverworldTilemap, $52e2
	dr IsSpawnPoint, $53ba
	dr RunMapSetupScript, $53d9
	dr SkipUpdateMapSprites, $557a
	dr CheckUpdatePlayerSprite, $5580
	dr Tilesets, $5621
	dr PokemonCenterPC, $57c5
	dr _PlayersHousePC, $5932
	dr BankOfMom, $6734
	dr DayCareMan, $6cad
	dr DayCareLady, $6d01
	dr DayCareManOutside, $715b
	dr _UnownPrinter, $749c
	dr PhotoStudio, $763e
	dr CheckBreedmonCompatibility, $76f7
	dr DayCareMon1, $7bf6
	dr DayCareMon2, $7c15


;SECTION "rom6", ROMX[$4000], BANK[6]
; ROM $06 : $18000 - $1BFFF


SECTION "rom7", ROMX[$4000], BANK[7]
; ROM $07 : $1C000 - $1FFFF

	dr LoadMapGroupRoof, $4000


SECTION "rom8", ROMX[$4000], BANK[8]
; ROM $08 : $20000 - $23FFF

	dr RestartClock, $4021


SECTION "rom9", ROMX[$4000], BANK[9]
; ROM $09 : $24000 - $27FFF

	dr StringBufferPointers, $4000
	dr _2DMenu_, $400e
	dr _StaticMenuJoypad, $4136
	dr _ScrollingMenuJoypad, $4139
	dr _PushWindow, $42a0
	dr _ExitMenu, $4307
	dr _InitVerticalMenuCursor, $43a6
	dr UpdateItemDescription, $43fc
	dr _InitScrollingMenu, $44e8
	dr _ScrollingMenu, $4504
	dr SwitchItemsInBag, $4842
	dr PlaceMenuItemName, $49ea
	dr PlaceMenuItemQuantity, $49f9
	dr PlaceMoneyTopRight, $4a36
	dr DisplayCoinCaseBalance, $4a76
	dr DisplayMoneyAndCoinBalance, $4a9f
	dr StartMenu_PrintBugContestStatus, $4b3a
	dr Kurt_SelectApricorn, $4bb9
	dr MonSubmenu, $4cae
	dr SelectQuantityToToss, $4f44
	dr TrainerCard, $5087
	dr ProfOaksPCBoot, $67f9
	dr InitDecorations, $6c47
	dr SetSpecificDecorationFlag, $73ec
	dr ToggleMaptileDecorations, $7520
	dr ToggleDecorationsVisibility, $7578
	dr GetTrainerDVs, $75d3
	dr _ReturnToBattle_UseBall, $7669


SECTION "rom10", ROMX[$4000], BANK[10]
; ROM $0a : $28000 - $2BFFF

	dr LinkTextboxAtHL, $4e2c
	dr TradeAnimation, $4e73
	dr TradeAnimationPlayer2, $4eab
	dr CheckTimeCapsuleCompatibility, $5aef
	dr EnterTimeCapsule, $5b68
	dr WaitForOtherPlayerToExit, $5b76
	dr SetBitsForLinkTradeRequest, $5b85
	dr SetBitsForBattleRequest, $5b99
	dr SetBitsForTimeCapsuleRequest, $5bad
	dr WaitForLinkedFriend, $5bc0
	dr CheckLinkTimeout_Receptionist, $5c0d
	dr TryQuickSave, $5cb2
	dr CheckBothSelectedSameRoom, $5cce
	dr TimeCapsule, $5cfb
	dr TradeCenter, $5d10
	dr Colosseum, $5d25
	dr CloseLink, $5d3a
	dr FailedLinkToPast, $5d42
	dr CableClubCheckWhichChris, $5d90
	dr DoMysteryGift, $5e41
	dr CopyMysteryGiftReceivedDecorationsToPC, $6529
	dr UnlockMysteryGift, $6551
	dr ResetDailyMysteryGiftLimitIfUnlocked, $655d
	dr InitRoamMons, $6855
	dr JumpRoamMons, $6958
	dr RandomUnseenWildMon, $6a6f
	dr RandomPhoneWildMon, $6b10
	dr RandomPhoneMon, $6b4f


SECTION "rom11", ROMX[$4000], BANK[11]
; ROM $0b : $2C000 - $2FFFF

	dr TrainerClassNames, $55b3
	dr MoveDeletion, $5779
	dr TMHMPocket, $5a27
	dr AskTeachTMHM, $5a77
	dr ChooseMonToLearnTMHM, $5aa9
	dr TeachTMHM, $5b07
	dr PrintMoveDescription, $5e53
	dr MoveDescriptions, $5e67


;SECTION "rom12", ROMX[$4000], BANK[12]
; ROM $0c : $30000 - $33FFF


SECTION "rom13", ROMX[$4000], BANK[13]
; ROM $0d : $34000 - $37FFF

	dr CheckTypeMatchup, $49cb
	dr BattleCommand_AttackUp, $62e5
	dr BattleCommand_DefenseUp, $62e9
	dr BattleCommand_SpeedUp, $62ed
	dr BattleCommand_SpecialAttackUp, $62f1
	dr BattleCommand_StatUp, $631d
	dr BattleCommand_StatUpMessage, $64b9
	dr BattleCommand_StatUpFailText, $655b
	dr CalcPlayerStats, $66d6
	dr GetItemHeldEffect, $7e21


SECTION "rom14", ROMX[$4000], BANK[14]
; ROM $0e : $38000 - $3BFFF
BattleText::

	dr GetTrainerClassName, $554a
	dr Battle_GetTrainerName, $5982
	dr GetTrainerName, $598a
	dr ConfusedNoMoreText, $7763


SECTION "rom15", ROMX[$4000], BANK[15]
; ROM $0f : $3C000 - $3FFFF

	dr FleeMons, $44bb
	dr CheckPlayerPartyForFitMon, $54d9
	dr GetPartyMonDVs, $56ba
	dr GetEnemyMonDVs, $56cf
	dr UpdatePlayerHUD, $5ba1
	dr UpdateEnemyHUD, $5c99
	dr MoveSelectionScreen, $60f6
	dr LoadEnemyMon, $65b0
	dr _BattleRandom, $6a54
	dr FillInExpBar, $7025
	dr GetBattleMonBackpic, $70d3
	dr GetEnemyMonFrontpic, $7112
	dr StartBattle, $7157
	dr PlaceGraphic, $72f2
	dr _DisplayLinkRecord, $7497


SECTION "Evolutions and Attacks", ROMX[$4000], BANK[16]
SECTION "rom16", ROMX[$4000], BANK[16]
; ROM $10 : $40000 - $43FFF

	dr Pokedex, $4000
	dr MoveNames, $56a0
	dr Moves, $5ccd
	dr EvolvePokemon, $63aa
	dr EvolveAfterBattle, $63b8
	dr LearnLevelMoves, $666a
	dr FillMoves, $66c4
	dr GetPreEvolution, $6974
	dr EvosAttacksPointers, $699f


SECTION "Pokedex Entries", ROMX[$4000], BANK[17]
SECTION "rom17", ROMX[$4000], BANK[17]
; ROM $11 : $44000 - $47FFF

	dr PokedexDataPointerTable1, $419e
	set_gs_diff -$20
	drd PokedexDataPointerTable2, $584e
	set_gs_diff $53
	drd SendMailToPC, $7a98
	drd DeletePartyMonMail, $7c8f
	drd IsAnyMonHoldingMail, $7cab


;SECTION "rom19", ROMX[$4000], BANK[19]
; ROM $13 : $4C000 - $4FFFF


SECTION "rom20", ROMX[$4000], BANK[20]
; ROM $14 : $50000 - $53FFF

	dr SelectMonFromParty, $4000
	dr LoadPartyMenuGFX, $404f
	dr WritePartyMenuTilemap, $405f
	dr InitPartyMenuGFX, $4346
	dr InitPartyMenuWithCancel, $436b
	dr InitPartyMenuNoCancel, $4393
	dr PartyMenuSelect, $43bd
	dr PlacePartyMenuText, $4400
	dr PrintPartyMenuActionText, $44c5
	dr LoadFishingGFX, $45bb
	dr SweetScentFromMenu, $4787
	dr _Squirtbottle, $480b
	dr _CardKey, $4866
	dr _BasementKey, $48a1
	dr CopyMonToTempMon, $48d3
	dr PrintMonTypes, $4996
	dr PrintMoveType, $49c3
	dr PrintType, $49dc
	dr GetTypeName, $49ed
	dr DrawPlayerHP, $4b6b
	dr DrawEnemyHP, $4b6f
	dr StatsScreenInit, $4bdc
	dr PrintTempMonStats, $51e7
	dr GetGender, $5237
	dr ListMovePP, $52aa
	dr Unused_PlaceEnemyHPLevel, $532a
	dr PlaceNonFaintStatus, $536e
	dr ListMoves, $53a9
	dr CalcLevel, $5455
	dr CalcExpAtLevel, $547c
	dr _SwitchPartyMons, $5547
	dr GetUnownLetter, $5675
	dr GetMonFrontpic, $56ac
	dr GetMonBackpic, $5713
	dr GetTrainerPic, $57a5
	dr DecompressGet2bpp, $57f5
	dr BaseData, $59ba
	dr PokemonNames, $791a


SECTION "rom33", ROMX[$4000], BANK[33]
; ROM $21 : $84000 - $87FFF

	dr _PrinterReceive, $42d5
	dr _PrintDiploma, $45f2


;SECTION "rom34", ROMX[$4000], BANK[34]
; ROM $22 : $88000 - $8BFFF


SECTION "rom35", ROMX[$4000], BANK[35]
; ROM $23 : $8C000 - $8FFFF

	dr DummyPredef35, $4000
	dr DummyPredef36, $4000
	dr UpdateTimeOfDayPal, $4001
	dr _TimeOfDayPals, $4011
	dr _UpdateTimePals, $4042
	dr FadeInFromWhite, $404b
	dr FadeOutToWhite, $4056
	dr FadeInFromBlack, $4064
	dr FadeOutToBlack, $406f
	dr ReplaceTimeOfDayPals, $4094
	dr DoBattleTransition, $41be
	dr PlayWhirlpoolSound, $46ee
	dr BlindingFlash, $46fb
	dr ShakeHeadbuttTree, $471e
	dr OWCutAnimation, $4848
	dr FlyFromAnim, $49f5
	dr FlyToAnim, $4a3b
	dr MagnetTrain, $4af0
	dr ClearSpriteAnims, $4dce
	dr PlaySpriteAnimationsAndDelayFrame, $4ddd
	dr PlaySpriteAnimations, $4de4
	dr _InitSpriteAnimStruct, $4e51
	dr _ReinitSpriteAnimFrame, $4f87
	set_gs_diff $1a
	drd ClearSpriteAnims2, $63b1
	drd LoadMenuMonIcon, $63dc
	drd UnfreezeMonIcons, $6548
	drd HoldSwitchmonIcon, $6563


SECTION "rom36", ROMX[$4000], BANK[36]
; ROM $24 : $90000 - $93FFF

	dr InitClock, $466f
	dr SetDayOfWeek, $4943
	dr PrintHour, $4a7e
	dr PokeGear, $4ad2
	dr _TownMap, $5976
	dr PlayRadio, $5a7f
	dr PokegearMap, $5b05
	dr _FlyMap, $5b17
	dr Pokedex_GetArea, $5d33
	dr Fish, $67ed
	dr _SlotMachine, $6aa1


SECTION "rom37", ROMX[$4000], BANK[37]
; ROM $25 : $94000 - $97FFF

	dr MapScenes, $4000
	dr MapGroupPointers, $40e5
	dr OverworldLoop, $65f1
	dr EnableScriptMode, $6b73
	dr ScriptEvents, $6b7b
	dr CallCallback, $7358
	dr WarpToSpawnPoint, $7a21
	dr ClearCmdQueue, $7bf6


;SECTION "rom38", ROMX[$4000], BANK[38]
; ROM $26 : $98000 - $9BFFF


;SECTION "rom39", ROMX[$4000], BANK[39]
; ROM $27 : $9C000 - $9FFFF


;SECTION "rom40", ROMX[$4000], BANK[40]
; ROM $28 : $A0000 - $A3FFF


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
	dr ReadPartyMonMail, $7507
	dr ItemIsMail, $7fd4


;SECTION "rom47", ROMX[$4000], BANK[47]
; ROM $2f : $BC000 - $BFFFF


SECTION "rom48", ROMX[$4000], BANK[48]
; ROM $30 : $C0000 - $C3FFF

	dr ChrisSpriteGFX, $4000
	dr RivalSpriteGFX, $43c0
	dr MomSpriteGFX, $4fc0


SECTION "rom49", ROMX[$4000], BANK[49]
; ROM $31 : $C4000 - $C7FFF

	dr PokeBallSpriteGFX, $7500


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


;SECTION "rom52", ROMX[$4000], BANK[52]
; ROM $34 : $D0000 - $D3FFF


;SECTION "rom53", ROMX[$4000], BANK[53]
; ROM $35 : $D4000 - $D7FFF


SECTION "rom54", ROMX[$4000], BANK[54]
; ROM $36 : $D8000 - $DBFFF
StdScripts::
	drs MagazineBookshelfScript, $3
	drs IncenseBurnerScript, $5
	drs MerchandiseShelfScript, $6
	drs TownMapScript, $7
	drs WindowScript, $8
	drs TVScript, $9
	drs Radio1Script, $b
	drs BugContestResultsWarpScript, $16
	drs PCScript, $2b


;SECTION "rom55", ROMX[$4000], BANK[55]
; ROM $37 : $DC000 - $DFFFF


SECTION "rom56", ROMX[$4000], BANK[56]
; ROM $38 : $E0000 - $E3FFF

	dr _Diploma, $4002
	dr _CardFlip, $47a7
	dr _UnownPuzzle, $587f
	dr _MemoryGame, $6564
	dr _DepositPKMN, $6aa0
	dr _WithdrawPKMN, $6c6b
	dr _MovePKMNWithoutMail, $6e38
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
	drd GoldSilverIntro, $5097


SECTION "rom58", ROMX[$4000], BANK[58]
; ROM $3a : $E8000 - $EBFFF
LoadMusicByte::

	dr _InitSound, $4000
	dr _UpdateSound, $4080
	dr _PlayMusic, $4b43
	dr _PlayCry, $4b80
	dr _PlaySFX, $4c0b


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
	dr LoadStatsScreenPageTilesGFX, $40d9
	dr CollisionPermissionTable, $734a
	dr Shrink1Pic, $744a
	dr Shrink2Pic, $74da
	dr _NameRater, $75b1
	dr PlaySlowCry, $7861
	dr NewPokedexEntry, $7895
	dr ConvertMon_1to2, $78d1
	dr UpdateUnownDex, $79e1
	dr CheckMagikarpLength, $7afb
	dr MagikarpHouseSign, $7c84
	dr GetFirstPokemonHappiness, $7cb3


SECTION "rom63", ROMX[$4000], BANK[63]
; ROM $3f : $FC000 - $FFFFF

	dr FightDebugMenu, $4001
	dr _AnimateTileset, $4003
