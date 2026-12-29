SECTION "Bank 00 Overdump", ROM0[$3d70]

INCLUDE "overdump/bank_00.asm"

; another partial overdump of CheckSFX
Overdump2_CheckSFX_partial:
	db $47
	jr nz, .playing
	ld a, [wChannel6Flags1]
	bit SOUND_CHANNEL_ON, a
	jr nz, .playing
	ld a, [wChannel7Flags1]
	bit SOUND_CHANNEL_ON, a
	jr nz, .playing
	ld a, [wChannel8Flags1]
	bit SOUND_CHANNEL_ON, a
	jr nz, .playing
	and a
	ret
.playing
	scf
	ret

Overdump2_TerminateExpBarSound:
	xor a
	ld [wChannel5Flags1], a
	ld [wPitchSweep], a
	ldh [rAUD1SWEEP], a
	ldh [rAUD1LEN], a
	ldh [rAUD1ENV], a
	ldh [rAUD1LOW], a
	ldh [rAUD1HIGH], a
	ret


SECTION "Bank 01 Overdump", ROMX[$7ec0], BANK[1]

INCLUDE "overdump/bank_01.asm"

; another partial overdump of OlderHaircutBrother
	jr Overdump2_HaircutOrGrooming

Overdump2_YoungerHaircutBrother:
	ld hl, Overdump2_HappinessData_YoungerHaircutBrother

Overdump2_HaircutOrGrooming:
	push hl
	farcall SelectMonFromParty
	pop hl
	jr c, .nope
	ld a, [wCurPartySpecies]
	cp EGG
	jr z, .egg
	push hl
	call $39bb ; GetCurNickname
	ld hl, wStringBuffer1
	ld de, wStringBuffer3
	ld bc, NAME_LENGTH
	call $3104 ; CopyBytes
	pop hl
	call $308c ; Random
.loop
	sub [hl]
	jr c, .ok
	inc hl
	inc hl
	inc hl
	jr .loop

.ok
	inc hl
	ld a, [hli]
	ld [wScriptVar], a
	ld c, [hl]
	call $7cfa ; ChangeHappiness
	ret

.nope
	xor a
	ld [wScriptVar], a
	ret

.egg
	ld a, 1
	ld [wScriptVar], a
	ret

Overdump2_HappinessData_OlderHaircutBrother:
	db 30 percent,     2, HAPPINESS_OLDERCUT1
	db 50 percent + 1, 3, HAPPINESS_OLDERCUT2
	db -1,             4, HAPPINESS_OLDERCUT3

Overdump2_HappinessData_YoungerHaircutBrother:
	db 60 percent + 1, 2, HAPPINESS_YOUNGCUT1
	db 30 percent,     3, HAPPINESS_YOUNGCUT2
	db -1,             4, HAPPINESS_YOUNGCUT3


SECTION "Bank 03 Overdump", ROMX[$7f60], BANK[3]

INCLUDE "overdump/bank_03.asm"

; partial overdump of GetPokeBallWobble
Overdump_GetPokeBallWobble_partial:
	inc a
	ld [wThrownBallWobbleCount], a

	cp 3 + 1
	jr z, .finished

	ld a, [wWildMon]
	and a
	ld c, 0
	ret nz

	ld hl, Overdump_WobbleProbabilities
	ld a, [wFinalCatchRate]
	ld b, a
.loop
	ld a, [hli]
	cp b
	jr nc, .checkwobble
	inc hl
	jr .loop

.checkwobble
	ld b, [hl]
	call $30bc ; Random
	cp b
	ld c, 0
	ret c
	ld c, 2
	ret

.finished
	ld a, [wWildMon]
	and a
	ld c, 1
	ret nz
	ld c, 2
	ret

Overdump_WobbleProbabilities:
	db   1,  63
	db   2,  75
	db   3,  84
	db   4,  90
	db   5,  95
	db   7, 103
	db  10, 113
	db  15, 126
	db  20, 134
	db  30, 149
	db  40, 160
	db  50, 169
	db  60, 177
	db  80, 191
	db 100, 201
	db 120, 211
	db 140, 220
	db 160, 227
	db 180, 234
	db 200, 240
	db 220, 246
	db 240, 251
	db 254, 253
	db 255, 255

Overdump_KnowsMove:
	ld a, MON_MOVES
	call $3a43 ; GetPartyParamLocation
	ld a, [wPutativeTMHMMove]
	ld b, a
	ld c, NUM_MOVES
.loop
	ld a, [hli]
	cp b
	jr z, .knows_move
	dec c
	jr nz, .loop
	and a
	ret

.knows_move
	ld hl, .KnowsMoveText
	call $0f84 ; PrintText
	scf
	ret

.KnowsMoveText:
	text_ram wStringBuffer1
	text "は　すでに"
	line "@"
	text_ram wStringBuffer2
	text "を　おぼえています"
	prompt


SECTION "Bank 04 Overdump", ROMX[$7ed4], BANK[4]

INCLUDE "overdump/bank_04.asm"

; another partial overdump of ContestDropOffMons
	dw wScriptVar
	ret

Overdump2_ContestReturnMons:
	ld hl, wPartySpecies + 1
	ld a, [wBugContestSecondPartySpecies]
	ld [hl], a
	ld b, 1
.loop
	ld a, [hli]
	cp -1
	jr z, .done
	inc b
	jr .loop

.done
	ld a, b
	ld [wPartyCount], a
	ret


SECTION "Bank 05 Overdump", ROMX[$7d03], BANK[5]

INCLUDE "overdump/bank_05.asm"

; this appears to be garbage data
	ds 30, $ff
	db $76
	ds 79, $ff

Overdump_GetEggFrontpic:
	push de
	ld [wCurPartySpecies], a
	ld [wCurSpecies], a
	call $39a3 ; GetBaseData
	ld hl, wBattleMonDVs
	ld a, $2d ; GetUnownLetterPredef
	call $2e70 ; Predef
	pop de
	ld a, $3c ; GetMonFrontpicPredef
	jp $2e70 ; Predef

Overdump_Hatch_UpdateFrontpicBGMapCenter:
	push af
	call $1474 ; WaitTop
	push hl
	push bc
	hlcoord 0, 0
	ld bc, SCREEN_AREA
	ld a, '　'
	call $3166 ; ByteFill
	pop bc
	pop hl
	ld a, b
	ldh [hBGMapAddress + 1], a
	ld a, c
	ldh [hGraphicStartTile], a
	lb bc, 7, 7
	ld a, $13 ; PlaceGraphicPredef
	call $2e70 ; Predef
	pop af
	call Overdump_Hatch_LoadFrontpicPal
	call $349a ; SetDefaultBGPAndOBP
	jp $3404 ; WaitBGMap

Overdump_EggHatch_DoAnimFrame:
	push hl
	push de
	push bc
	callfar PlaySpriteAnimations
	call DelayFrame
	pop bc
	pop de
	pop hl
	ret

Overdump_EggHatch_AnimationSequence:
	ld a, [wNamedObjectIndex]
	ld [wJumptableIndex], a
	ld a, [wCurSpecies]
	push af
	ld de, MUSIC_NONE
	call $3c42 ; PlayMusic
	farcall BlankScreen
	call $04c5 ; DisableLCD
	ld hl, Overdump_EggHatchGFX
	ld de, vTiles0 tile $00
	ld bc, 1 tiles
	ld a, BANK(Overdump_EggHatchGFX)
	call $0e0a ; FarCopyBytes
	farcall ClearSpriteAnims
	ld de, vTiles2 tile $00
	ld a, [wJumptableIndex]
	call Overdump_GetEggFrontpic
	ld de, vTiles2 tile $31
	ld a, EGG
	call Overdump_GetEggFrontpic
	ld de, MUSIC_EVOLUTION_RED
	call $3c42 ; PlayMusic
	call $04e7 ; EnableLCD
	hlcoord 7, 4
	ld b, HIGH(vBGMap0)
	ld c, $31
	ld a, EGG
	call Overdump_Hatch_UpdateFrontpicBGMapCenter
	ld c, 80
	call DelayFrames
	xor a
	ld [wFrameCounter], a
	ldh a, [hSCX]
	ld b, a
.outerloop
	ld hl, wFrameCounter
	ld a, [hl]
	inc [hl]
	cp 8
	jr nc, .done
	ld e, [hl]
.loop
	ld a, 2
	ldh [hSCX], a
	ld a, -2
	ld [wGlobalAnimXOffset], a
	call Overdump_EggHatch_DoAnimFrame
	ld c, 2
	call DelayFrames
	ld a, -2
	ldh [hSCX], a
	ld a, 2
	ld [wGlobalAnimXOffset], a
	call Overdump_EggHatch_DoAnimFrame
	ld c, 2
	call DelayFrames
	dec e
	jr nz, .loop
	ld c, 16
	call DelayFrames
	call Overdump_EggHatch_CrackShell
	jr .outerloop

.done
	ld de, SFX_EGG_HATCH
	call $3ca7 ; PlaySFX
	xor a
	ldh [hSCX], a
	ld [wGlobalAnimXOffset], a
	call $3119 ; ClearSprites
	hlcoord 6, 3
	ld b, HIGH(vBGMap0)
	ld c, $00 ; Hatchling tiles start here
	ld a, [wJumptableIndex]
	call Overdump_Hatch_UpdateFrontpicBGMapCenter
	call $3cd9 ; WaitSFX
	ld a, [wJumptableIndex]
	call $3931 ; PlayMonCry
	pop af
	ld [wCurSpecies], a
	ret

Overdump_Hatch_LoadFrontpicPal:
	ld [wPlayerHPPal], a
	ld b, SCGB_EVOLUTION
	ld c, $0
	jp $34d7 ; GetSGBLayout

Overdump_EggHatch_CrackShell:
	ld a, [wFrameCounter]
	dec a
	and $7
	cp $7
	ret z
	srl a
	ret nc
	swap a
	srl a
	add 9 * TILE_WIDTH
	ld d, a
	ld e, 11 * TILE_WIDTH
	ld a, SPRITE_ANIM_OBJ_EGG_CRACK
	call $3bd5 ; InitSpriteAnimStruct
	ld hl, SPRITEANIMSTRUCT_TILE_ID
	add hl, bc
	ld [hl], $0
	ld de, SFX_EGG_CRACK
	jp $3ca7 ; PlaySFX

Overdump_EggHatchGFX:
INCBIN "gfx/evo/egg_hatch.2bpp"

Overdump_DayCareMon1:
	ld hl, Overdump_LeftWithDayCareManText
	call $0f84 ; PrintText
	ld a, [wBreedMon1Species]
	call $3931 ; PlayMonCry
	ld a, [wDayCareLady]
	bit DAYCARELADY_HAS_MON_F, a
	jr z, Overdump_DayCareMonCursor
	call $0aa2 ; PromptButton
	ld hl, wBreedMon2Nickname
	call Overdump_DayCareMonCompatibilityText
	jp $0f84 ; PrintText

Overdump_DayCareMon2:
	ld hl, Overdump_LeftWithDayCareLadyText
	call $0f84 ; PrintText
	ld a, [wBreedMon2Species]
	call $3931 ; PlayMonCry
	ld a, [wDayCareMan]
	bit DAYCAREMAN_HAS_MON_F, a
	jr z, Overdump_DayCareMonCursor
	call $0aa2 ; PromptButton
	ld hl, wBreedMon1Nickname
	call Overdump_DayCareMonCompatibilityText
	jp $0f84 ; PrintText

Overdump_DayCareMonCursor:
	jp $0a73 ; WaitPressAorB_BlinkCursor

Overdump_LeftWithDayCareLadyText:
	text "そだてや　ばあさんに　あずけた"
	line "@"
	text_ram wBreedMon2Nickname
	text "だ"
	done

Overdump_LeftWithDayCareManText:
	text "そだてや　じいさんに　あずけた"
	line "@"
	text_ram wBreedMon1Nickname
	text "だ"
	done

Overdump_DayCareMonCompatibilityText:
	push bc
	ld de, wStringBuffer1
	ld bc, NAME_LENGTH
	call $3134 ; CopyBytes
	call $76e4 ; CheckBreedmonCompatibility
	pop bc
	ld a, [wBreedingCompatibility]
	ld hl, .BreedBrimmingWithEnergyText
	cp -1
	jr z, .done
	ld hl, .BreedNoInterestText
	and a
	jr z, .done
	ld hl, .BreedAppearsToCareForText
	cp 230
	jr nc, .done
	cp 70
	ld hl, .BreedFriendlyText
	jr nc, .done
	ld hl, .BreedShowsInterestText

.done
	ret

.BreedBrimmingWithEnergyText:
	text "げんき　いっぱいだ！"
	prompt

.BreedNoInterestText:
	text_ram wStringBuffer1
	text "には　ぜんぜん"
	line "きょうみ<GA>なさそう"
	prompt

.BreedAppearsToCareForText:
	text_ram wStringBuffer1
	text "を　とっても"
	line "きにいっている　ようだ！"
	prompt

.BreedFriendlyText:
	text_ram wStringBuffer1
	text "とは　なかなか"
	line "あいしょうがいいようだ"
	prompt

.BreedShowsInterestText:
	text_ram wStringBuffer1
	text "を　すこし"
	line "きにしている　ようだ"
	prompt

Overdump2_DayCareMonPrintEmptyString:
	ld hl, .string
	ret

.string
	db "@"


SECTION "Bank 09 Overdump", ROMX[$7ec6], BANK[9]

INCLUDE "overdump/bank_09.asm"


SECTION "Bank 0b Overdump", ROMX[$7e7e], BANK[11]

; partial overdump of BeatUpDescription
	db   "の　#が"
	next "こうげきに　さんか　してくれる@"


SECTION "Bank 0d Overdump", ROMX[$7fbf], BANK[13]

INCLUDE "overdump/bank_0d.asm"


SECTION "Bank 0e Overdump", ROMX[$7f43], BANK[14]

INCLUDE "overdump/bank_0e.asm"


SECTION "Bank 0f Overdump", ROMX[$7f0f], BANK[15]

INCLUDE "overdump/bank_0f.asm"


SECTION "Bank 11 Overdump", ROMX[$7f45], BANK[17]

	db "@"

; partial overdump of MailboxPC.SubMenuData
	db "たせる@"
	db "やめる@"

; another partial overdump of MailboxPC.SubMenuData
	db "を　よむ@"
	db "リュックに　もどす@"
	db "#に　もたせる@"
	db "やめる@"


SECTION "Bank 12 Overdump", ROMX[$7fac], BANK[18]

; partial overdump of Gold's ElectabuzzFrontpic
INCBIN "gfx/pokemon/electabuzz/front_gold.2bpp.lz", 403


SECTION "Bank 13 Overdump", ROMX[$7ffd], BANK[19]

	db $2f, $07


SECTION "Bank 15 Overdump", ROMX[$7fb8], BANK[21]

; partial overdump of Gold's PikachuBackpic
INCBIN "gfx/pokemon/pikachu/back.2bpp.lz", 282


SECTION "Bank 17 Overdump", ROMX[$7ffe], BANK[23]

; partial overdump of Gold's "Bank 17 Overdump"
INCBIN "gfx/pokemon/mew/back.2bpp.lz", 333


SECTION "Bank 1c Overdump", ROMX[$7fbc], BANK[28]

; partial overdump of Gold's UnownZBackpic
INCBIN "gfx/pokemon/unown_z/back.2bpp.lz", 60

	db $ff


SECTION "Bank 1e Overdump", ROMX[$7fca], BANK[30]

; partial overdump of Gold's UnownIBackpic
INCBIN "gfx/pokemon/unown_i/back.2bpp.lz", 46


SECTION "Bank 23 Overdump", ROMX[$79e4], BANK[35]

; partial overdump of BigmonIcon
INCBIN "gfx/icons/bigmon.2bpp", 102


SECTION "Bank 24 Overdump", ROMX[$7e30], BANK[36]

; partial overdump of Slots3LZ
INCBIN "gfx/slots/slots_3.2bpp.lz", 348

; another partial overdump of Slots3LZ
INCBIN "gfx/slots/slots_3.2bpp.lz", 502


SECTION "Bank 25 Overdump", ROMX[$7daa], BANK[37]

INCLUDE "overdump/bank_25.asm"

; another partial overdump of StartBattleWithMapTrainerScript
	dwb wRunningTrainerBattleScript, -1

Overdump2_AlreadyBeatenTrainerScript:
	scripttalkafter

; another partial overdump of StartBattleWithMapTrainerScript
	trainertext TRAINERTEXT_SEEN
	waitbutton
	closetext
	loadtemptrainer
	startbattle
	reloadmapafterbattle
	trainerflagaction SET_FLAG
	loadmem wRunningTrainerBattleScript, -1

Overdump3_AlreadyBeatenTrainerScript:
	scripttalkafter


SECTION "Bank 26 Overdump", ROMX[$7feb], BANK[38]

; partial overdump of VictoryRoadGate_MapEvents
	db HIGH(EVENT_FOUGHT_SNORLAX)


SECTION "Bank 27 Overdump", ROMX[$7ff6], BANK[39]

INCLUDE "overdump/bank_27.asm"


SECTION "Bank 29 Overdump", ROMX[$7ff8], BANK[41]

; partial overdump of Route5CleanseTagHouse_MapEvents
	db HIGH(-1)


SECTION "Bank 2c Overdump", ROMX[$7ff4], BANK[44]

INCLUDE "overdump/bank_2c.asm"


SECTION "Bank 2d Overdump", ROMX[$7fe7], BANK[45]

; partial overdump of CianwoodLugiaSpeechHouse_MapEvents
	db SPRITE_TWIN, 2 + 4, 0 + 4, SPRITEMOVEDATA_STANDING_UP
	dn 0, 0
	db -1, -1
	dn 0, OBJECTTYPE_SCRIPT
	db 0
	dw $7f23 ; CianwoodLugiaSpeechHouseTwinScript
	dw -1


SECTION "Bank 2e Overdump", ROMX[$7fe9], BANK[46]

; partial overdump of ItemIsMail
	ld hl, Overdump_MailItems
	ld de, 1
	jp $315f ; IsInArray

Overdump_MailItems:
	db FLOWER_MAIL
	db SURF_MAIL
	db LITEBLUEMAIL
	db PORTRAITMAIL
	db LOVELY_MAIL
	db EON_MAIL
	db MORPH_MAIL
	db BLUESKY_MAIL
	db MUSIC_MAIL
	db MIRAGE_MAIL
	db -1


SECTION "Bank 2f Overdump", ROMX[$7fed], BANK[47]

; partial overdump of OaksLab_MapEvents
	db $7f ; HIGH(OaksAssistant3Script)
	dw -1


SECTION "Bank 35 Overdump", ROMX[$7fd8], BANK[53]

; partial overdump of SeafoamGym_MapEvents
	db 0 ; filler

	db 1 ; warp events

	db 5, 5, 1
	map_id ROUTE_20

	db 0 ; coord events

	db 0 ; bg events

	db 2 ; object events

	db SPRITE_BLAINE, 2 + 4, 5 + 4, SPRITEMOVEDATA_STANDING_DOWN
	dn 0, 0
	db -1, -1
	dn PAL_NPC_BROWN, OBJECTTYPE_SCRIPT
	db 0
	dw $7dbb ; SeafoamGymBlaineScript
	dw -1

	db SPRITE_GYM_GUIDE, 5 + 4, 6 + 4, SPRITEMOVEDATA_STANDING_UP
	dn 0, 0
	db -1, -1
	dn PAL_NPC_BLUE, OBJECTTYPE_SCRIPT
	db 0
	dw $7df1 ; SeafoamGymGuideScript
	dw EVENT_SEAFOAM_GYM_GYM_GUIDE


SECTION "Bank 39 Overdump", ROMX[$7a5e], BANK[57]

; partial overdump of Intro_FireGFX3
INCBIN "gfx/intro/fire3.2bpp.lz", 822


SECTION "Bank 3c Overdump", ROMX[$7f38], BANK[60]

INCLUDE "overdump/bank_3c.asm"


SECTION "Bank 3d Overdump", ROMX[$7f35], BANK[61]

; partial overdump of Music_PokeFluteChannel_Ch3.sub1
	note C_, 2
	octave 5
	note G_, 2
	note A_, 2
	note F_, 2
	note G_, 4
	sound_ret

; another partial overdump of Music_PokeFluteChannel_Ch3
Overdump_Music_PokeFluteChannel_Ch3_partial:
	note_type 12, 1, 0
	sound_call .sub1
	sound_call .sub1
.mainloop:
	rest 4
	octave 4
	note C_, 2
	octave 5
	note F_, 2
	note E_, 2
	note F_, 2
	octave 6
	note C_, 4
	rest 4
	octave 4
	note C_, 2
	octave 5
	note G_, 2
	note F#, 2
	note G_, 2
	octave 6
	note C_, 4
	octave 5
	note B_, 2
	note A_, 2
	note B_, 4
	note A_, 2
	note G_, 2
	note A_, 4
	note G_, 2
	note F#, 2
	note G_, 8
	rest 4
	sound_call .sub1
	sound_loop 0, .mainloop

.sub1:
	octave 5
	note E_, 2
	note F_, 2
	note G_, 4
	note A_, 2
	note G_, 2
	octave 6
	note C_, 4
	note C_, 2
	note D_, 2
	note C_, 2
	octave 5
	note G_, 2
	note A_, 2
	note F_, 2
	note G_, 4
	sound_ret


SECTION "Bank 3e Overdump", ROMX[$7d1d], BANK[62]

INCLUDE "overdump/bank_3e.asm"

; partial overdump of CalcMagikarpLength
Overdump2_CalcMagikarpLength_partial:
	ldh [hDividend + 1], a
	ld a, [hl]
	ldh [hDivisor], a
	ld b, 2
	call $31e3 ; Divide
	ldh a, [hQuotient + 3]
	ld c, a

	xor a
	ldh [hMultiplicand + 0], a
	ldh [hMultiplicand + 1], a
	ld a, 100
	ldh [hMultiplicand + 2], a
	ld a, [wTempByteValue]
	ldh [hMultiplier], a
	call $31d8 ; Multiply
	ld b, 0
	ldh a, [hProduct + 3]
	add c
	ld e, a
	ldh a, [hProduct + 2]
	adc b
	ld d, a
	jr .done

.next
	inc hl
	ld a, [wTempByteValue]
	inc a
	ld [wTempByteValue], a
	cp 16
	jr c, @ - 68 ; .read

	call .BCMinusDE
	ld hl, 1600
	add hl, bc
	ld d, h
	ld e, l

.done
	ld hl, wMagikarpLength
	ld [hl], d
	inc hl
	ld [hl], e
	ret

.BCLessThanDE:
	ld a, b
	cp d
	ret c
	ret nc
	ld a, c
	cp e
	ret

.BCMinusDE:
	ld a, c
	sub e
	ld c, a
	ld a, b
	sbc d
	ld b, a
	ret

Overdump2_MagikarpLengths:
	dwb   110, 1
	dwb   310, 2
	dwb   710, 4
	dwb  2710, 20
	dwb  7710, 50
	dwb 17710, 100
	dwb 32710, 150
	dwb 47710, 150
	dwb 57710, 100
	dwb 62710, 50
	dwb 64710, 20
	dwb 65210, 5
	dwb 65410, 2
	dwb 65510, 1

Overdump2_MagikarpHouseSign:
	ld a, [wBestMagikarpLength]
	ld [wMagikarpLength], a
	ld a, [wBestMagikarpLength + 1]
	ld [wMagikarpLength + 1], a
	call $7d02 ; PrintMagikarpLength
	ld hl, .KarpGuruRecordText
	call $0f84 ; PrintText
	ret

.KarpGuruRecordText:
	text "ただいま<NO>きろく"
	line "@"
	text_ram wStringBuffer1
	text "センチ　@"
	text_ram wMagikarpRecordHoldersName
	text_promptbutton
	text_end

Overdump2_GetFirstPokemonHappiness:
	ld hl, wPartyMon1Happiness
	ld bc, PARTYMON_STRUCT_LENGTH
	ld de, wPartySpecies
.loop
	ld a, [de]
	cp EGG
	jr nz, .done
	inc de
	add hl, bc
	jr .loop

.done
	ld [wNamedObjectIndex], a
	ld a, [hl]
	ld [wScriptVar], a
	call $35d0 ; GetPokemonName
	ld hl, wStringBuffer1
	ld de, wStringBuffer3
	ld bc, NAME_LENGTH
	jp $3134 ; CopyBytes

Overdump2__DisappearUser:
	xor a
	ldh [hBGMapMode], a
	ldh a, [hBattleTurn]
	and a
	jr z, .player
	call Overdump2_GetEnemyFrontpicCoords
	jr .okay
.player
	call Overdump2_GetPlayerBackpicCoords
.okay
	call $0ee3 ; ClearBox
	jr Overdump2_FinishAppearDisappearUser

Overdump2__AppearUser:
	xor a
	ldh [hBGMapMode], a
	ldh a, [hBattleTurn]
	and a
	jr z, .player
	call Overdump2_GetEnemyFrontpicCoords
	xor a
	jr .okay
.player
	call Overdump2_GetPlayerBackpicCoords
	ld a, $31
.okay
	ldh [hGraphicStartTile], a
	ld a, $13 ; PlaceGraphic
	call $2e70 ; Predef
Overdump2_FinishAppearDisappearUser:
	ld a, $1
	ldh [hBGMapMode], a
	ret

Overdump2_GetEnemyFrontpicCoords:
	hlcoord 12, 0
	lb bc, 7, 7
	ret

Overdump2_GetPlayerBackpicCoords:
	hlcoord 2, 6
	lb bc, 6, 6
	ret
