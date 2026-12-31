SECTION "Bank 00 Overdump", ROM0[$3d70]

INCLUDE "overdump/bank_00.asm"


SECTION "Bank 01 Overdump", ROMX[$7efb], BANK[1]

INCLUDE "overdump/bank_01.asm"

; another partial overdump of HaircutOrGrooming
Overdump2_HaircutOrGrooming_partial:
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


SECTION "Bank 02 Overdump", ROMX[$7b5d], BANK[2]

INCLUDE "overdump/bank_02.asm"


SECTION "Bank 03 Overdump", ROMX[$7f60], BANK[3]

INCLUDE "overdump/bank_03.asm"


SECTION "Bank 04 Overdump", ROMX[$7ed4], BANK[4]

INCLUDE "overdump/bank_04.asm"


SECTION "Bank 05 Overdump", ROMX[$7d03], BANK[5]

INCLUDE "overdump/bank_05.asm"


SECTION "Bank 09 Overdump", ROMX[$7ec6], BANK[9]

INCLUDE "overdump/bank_09.asm"


SECTION "Bank 0d Overdump", ROMX[$7fbf], BANK[13]

INCLUDE "overdump/bank_0d.asm"


SECTION "Bank 0e Overdump", ROMX[$7f43], BANK[14]

INCLUDE "overdump/bank_0e.asm"


SECTION "Bank 0f Overdump", ROMX[$7f0f], BANK[15]

; partial overdump of BattleCommandPointers
	db HIGH(BattleCommand_CheckRollout)

INCLUDE "overdump/bank_0f.asm"

; another partial overdump of BattleCommandPointers
	dw BattleCommand_MoveDelay
	dw BattleCommand_MoveAnim
	dw BattleCommand_TriStatusChance
	dw BattleCommand_SuperEffectiveLoopText
	dw BattleCommand_StartLoop


SECTION "Bank 13 Overdump", ROMX[$7ffd], BANK[19]

	db $2f, $07


SECTION "Bank 16 Overdump", ROMX[$7ff2], BANK[22]

; partial overdump of Teacher M's pic
INCBIN "gfx/trainers/teacher_m.2bpp.lz", 329


SECTION "Bank 17 Overdump", ROMX[$7fd1], BANK[23]

; partial overdump of Mew's back pic
INCBIN "gfx/pokemon/mew/back.2bpp.lz", 288


SECTION "Bank 18 Overdump", ROMX[$7fe7], BANK[24]

; partial overdump of Xatu's back pic
INCBIN "gfx/pokemon/xatu/back.2bpp.lz", 295


SECTION "Bank 19 Overdump", ROMX[$7fed], BANK[25]

; partial overdump of Igglybuff's back pic
INCBIN "gfx/pokemon/igglybuff/back.2bpp.lz", 239


SECTION "Bank 1b Overdump", ROMX[$7fff], BANK[27]

	db $ff


SECTION "Bank 1c Overdump", ROMX[$7fff], BANK[28]

	db $ff


SECTION "Bank 25 Overdump", ROMX[$7daa], BANK[37]

INCLUDE "overdump/bank_25.asm"


SECTION "Bank 27 Overdump", ROMX[$7ff6], BANK[39]

INCLUDE "overdump/bank_27.asm"


SECTION "Bank 2c Overdump", ROMX[$7ff4], BANK[44]

INCLUDE "overdump/bank_2c.asm"


SECTION "Bank 2e Overdump", ROMX[$56ed], BANK[46]

; partial overdump of Silver's "Pics 14"
INCBIN "gfx/pokemon/unown_x/front.2bpp.lz", 91
INCBIN "gfx/pokemon/unown_q/back.2bpp.lz"
INCBIN "gfx/pokemon/unown_u/front.2bpp.lz"
INCBIN "gfx/pokemon/unown_q/front.2bpp.lz"
INCBIN "gfx/pokemon/unown_p/front.2bpp.lz"
INCBIN "gfx/pokemon/unown_y/back.2bpp.lz"
INCBIN "gfx/pokemon/unown_p/back.2bpp.lz"
INCBIN "gfx/pokemon/unown_i/back.2bpp.lz"
INCBIN "gfx/pokemon/unown_i/front.2bpp.lz"
INCBIN "gfx/pokemon/unown_r/back.2bpp.lz"
INCBIN "gfx/pokemon/unown_r/front.2bpp.lz"


SECTION "Bank 2f Overdump", ROMX[$7fed], BANK[47]

; partial overdump of OaksLab_MapEvents
	db 4 + 4, 1 + 4, SPRITEMOVEDATA_WANDER
	dn 1, 1
	db -1, -1
	dn 0, OBJECTTYPE_SCRIPT
	db 0
	dw $7bf5 ; OaksAssistant3Script
	dw -1


SECTION "Bank 35 Overdump", ROMX[$7fd8], BANK[53]

; partial overdump of SeafoamGym_MapEvents
	db 5 + 4, SPRITEMOVEDATA_STANDING_DOWN
	dn 0, 0
	db -1, -1
	dn PAL_NPC_BROWN, OBJECTTYPE_SCRIPT
	db 0
	dw $7daf ; SeafoamGymBlaineScript
	dw -1

	db SPRITE_GYM_GUIDE, 5 + 4, 6 + 4, SPRITEMOVEDATA_STANDING_UP
	dn 0, 0
	db -1, -1
	dn PAL_NPC_BLUE, OBJECTTYPE_SCRIPT
	db 0
	dw $7de5 ; SeafoamGymGuideScript
	dw EVENT_SEAFOAM_GYM_GYM_GUIDE

; another partial overdump of SeafoamGym_MapEvents
	dw $7de9 ; SeafoamGymGuideScript
	dw EVENT_SEAFOAM_GYM_GYM_GUIDE

; another partial overdump of Route8_MapEvents
	db 27 + 4, SPRITEMOVEDATA_STANDING_RIGHT
	dn 0, 0
	db -1, -1
	dn PAL_NPC_BROWN, OBJECTTYPE_TRAINER
	db 2
	dw $7dd0 ; TrainerSupernerdTom
	dw -1


SECTION "Bank 3c Overdump", ROMX[$7f38], BANK[60]

INCLUDE "overdump/bank_3c.asm"


SECTION "Bank 3d Overdump", ROMX[$7f35], BANK[61]

; partial overdump of Music_PokeFluteChannel_Ch3
Overdump_Music_PokeFluteChannel_Ch3_partial:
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
	sound_loop 0, $7f33 ; .mainloop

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

; another partial overdump of Music_PokeFluteChannel_Ch3
	db $7f ; HIGH(.mainloop)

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


SECTION "Bank 3f Overdump", ROMX[$5d49], BANK[63]

; partial overdump of a sound debug engine

	db $67 ; partial 'bit B_PAD_RIGHT, a'
	jp nz, Overdump_DebugAudio_PressRight
	bit B_PAD_LEFT, a
	jp nz, Overdump_DebugAudio_PressLeft

	call DelayFrame
	jr @ - 45

Overdump_DebugAudio_PressA:
	ld de, MUSIC_NONE
	call $3c14 ; PlayMusic
	ld a, [wcf22]
	ld e, a
	ld a, [wcf22 + 1]
	ld d, a
	call $3c14 ; PlayMusic
	jp $5d28

Overdump_DebugAudio_PressUp:
	ld a, [wcf21]
	inc a
	cp $03
	jr nz, .no_overflow
	xor a
.no_overflow
	ld [wcf21], a
	call Overdump_DisplaySelectedMusic
	call $33d6 ; WaitBGMap
	jp $5d28

Overdump_DebugAudio_PressDown:
	ld a, [wcf21]
	dec a
	cp -1
	jr nz, .no_underflow
	ld a, $02
.no_underflow
	ld [wcf21], a
	call Overdump_DisplaySelectedMusic
	call $33d6 ; WaitBGMap
	jp $5d28

Overdump_DebugAudio_PressUnknown:
	ld de, MUSIC_NONE
	call $3c14 ; PlayMusic
	jp $5d28

Overdump_DisplaySelectedMusic:
	xor a
	ldh [hBGMapMode], a
	hlcoord 0, 6
	lb bc, 4, 18
	call Textbox
	hlcoord 1, 10
	ld de, .MenuString
	call PlaceString
	ld hl, Overdump_MusicTable
	ld a, [wcf21]
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	ldi a, [hl]
	ld [wcf22], a
	ldi a, [hl]
	ld [wcf22 + 1], a
	ldi a, [hl]
	ld e, a
	ld d, [hl]
	hlcoord 4, 8
	call PlaceString
	ret

.MenuString:
	db "じょうげでへんこう　エーでさいせい@"

Overdump_DebugAudio_PressStart:
	ld a, [wcf24]
	ld e, a
	ld d, 0
	call $3c79 ; PlaySFX
	jp $5d28

Overdump_DebugAudio_PressRight:
	ld a, [wcf24]
	inc a
	cp NUM_SFX
	jr nz, .no_overflow
	xor a
.no_overflow
	ld [wcf24], a
	call Overdump_DisplaySelectedSFX
	call $33d6 ; WaitBGMap
	jp $5d28

Overdump_DebugAudio_PressLeft:
	ld a, [wcf24]
	dec a
	cp -1
	jr nz, .no_underflow
	ld a, SFX_GET_TRADEMON
.no_underflow
	ld [wcf24], a
	call Overdump_DisplaySelectedSFX
	call $33d6 ; WaitBGMap
	jp $5d28

Overdump_DisplaySelectedSFX:
	xor a
	ldh [hBGMapMode], a
	hlcoord 0, 12
	lb bc, 4, 18
	call Textbox
	hlcoord 1, 16
	ld de, .MenuString
	call PlaceString
	hlcoord 4, 14
	ld de, .SFX
	call PlaceString
	ld de, wcf24
	hlcoord 9, 14
	lb bc, 1, 3
	call $3221 ; PrintNum
	ret

.MenuString:
	db "さゆうでへんこう　スタートでさいせい@"

.SFX:
	db "こうかおん@"

Overdump_MusicTable:
	dw MUSIC_SS_AQUA,         .FastShip
	dw MUSIC_VERMILION_CITY,  .VermilionCity
	dw MUSIC_ROCKET_OVERTURE, .RocketOverture
	dw MUSIC_SHOW_ME_AROUND,  .ShowMeAround

.Title:          db "タイトル@"
.Route1:         db "どうロ１@"
.Route2:         db "どうロ２@"
.Route3:         db "どうロ３@"
.Route4:         db "どうロ４@"
.Route5:         db "どうロ５@"
.Route6:         db "どうロ６@"
.Battle1:        db "せんとう１@"
.Battle3:        db "せんとう３@"
.Battle4:        db "せんとう４@"
.Battle5:        db "せんとう５@"
.PokemonCenter:  db "#センター@"
.Opponent1:      db "あいて１@"
.Opponent2:      db "あいて２@"
.Opponent3:      db "あいて３@"
.Heal:           db "あさ@"
.Dungeon1:       db "ダンジ１@"
.Dungeon2:       db "ダンジ２@"
.Dungeon3:       db "ダンジ３@"
.Dungeon4:       db "ダンジ４@"
.ShowMeAround:   db "つれあるき@"
.GameCorner:     db "カジノ@"
.Bicycle:        db "じてんしや@"
.Opening:        db "スタートデモ@"
.HallOfFame:     db "でんどう@"
.City1:          db "まち１@"
.City2:          db "まち２@"
.City3:          db "まち３@"
.City4:          db "まち４@"
.City5:          db "まち５@"
.City6:          db "まち６@"
.Victory1:       db "かち１@"
.Victory2:       db "かち２@"
.Victory22:      db "かち２２@"
.Victory3:       db "かち３@"
.Victory4:       db "かち４@"
.Gym:            db "ジム@"
.HomeTown:       db "ホームタウン@"
.Lab:            db "けんきゅうじょ@"
.ProfOak:        db "オーキド@"
.Rival:          db "ライバル@"
.SSAnne:         db "サントアンヌ@"
.Surf:           db "うみ@"
.Evolution:      db "#しんか@"
.Tower1:         db "とう１@"
.Tower2:         db "とう２@"
.Ending:         db "エンディング@"
.Town1:          db "ごうタウン１@"
.City12:         db "まち１２@"
.City14:         db "まち１４@"
.City17:         db "まち１７@"
.Dungeon17:      db "ダンジ１７@"
.Battle11:       db "せんとう１１@"
.Battle11Night:  db "せんとう１１　よる@"
.Battle13:       db "せんとう１３@"
.Route13:        db "どうロ１３@"
.Town2:          db "ごうタウン２@"
.Town3:          db "ごうタウン３@"
.Battle12:       db "せんとう１２@"
.Battle14:       db "せんとう１４@"
.Battle15:       db "せんとう１５@"
.Battle16:       db "せんとう１６@"
.Lab11:          db "けんきゅうじょ１１@"
.Rival1:         db "ライバル１@"
.Rival2:         db "ライバル２@"
.Dungeon112:     db "ダンジ１１２@"
.Route15:        db "どうロ１５@"
.Route18:        db "どうロ１８@"
.FastShip:       db "こうそくせん@"
.Youngster:      db "しょうねん@"
.Beauty:         db "しょうじょ@"
.Rocket:         db "ロケットだん@"
.Pokemaniac:     db "あやしい@"
.Sage:           db "ぼうず@"
.NewBarkTown:    db "ワカバ@"
.GoldenrodCity:  db "コガネ@"
.VermilionCity:  db "クチバ@"
.PokemonChannel: db "ラジオ@"
.PokeFlute:      db "#のふえ@"
.TinTower:       db "エンジュ　９とう@"
.SproutTower:    db "キキョウ　３とう@"
.BurnedTower:    db "やけたとう@"
.Lighthouse:     db "とうだい@"
.Route42_44:     db "ロード　４２ー４４@"
.IndigoPlateau:  db "ロード　#リーグ@"
.Route38_39:     db "ロード　３８ー３９@"
.RocketHideout:  db "アジト　チョウジ@"
.DragonsDen:     db "りゅうのあな@"
.AlphRadio:      db "アンノーンでんぱ@"
.CountryRoad:    db "ごうロード@"
.ShowMeAround2:  db "つれてけ２@"
.Tower15:        db "とう１５@"
.PokemonLullaby: db "こもり@"
.PokemonMarch:   db "マーチ@"
.Opening1:       db "かいしデモ１@"
.Opening2:       db "かいしデモ２@"
.MainMenu:       db "スタート@"
.RuinsOfAlph:    db "いせき@"
.RocketOverture: db "せんきょ@"

INCLUDE "overdump/bank_3f.asm"
INCLUDE "overdump/bank_3f_2.asm"

; another partial overdump of DebugTileset_UpdatePalettes
	dw DelayFrame
	ret

Overdump2_DebugTileset_Joypad:
	ld a, [wDebugTilesetRGBJumptableIndex]
	maskbits 4
	ld e, a
	ld d, 0
	ld hl, .PointerTable
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp hl

.PointerTable:
	dw Overdump2_DebugTileset_SelectColorBox
	dw Overdump2_DebugTileset_ChangeRedValue
	dw Overdump2_DebugTileset_ChangeGreenValue
	dw Overdump2_DebugTileset_ChangeBlueValue

Overdump2_DebugTileset_SelectColorBox:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_DOWN
	jr nz, Overdump2_DebugTileset_NextRGBColor
	ld a, [hl]
	and PAD_LEFT
	jr nz, .left
	ld a, [hl]
	and PAD_RIGHT
	jr nz, .right
	ret

.left
	ld a, [wDebugTilesetCurColor]
	dec a
	jr .done

.right
	ld a, [wDebugTilesetCurColor]
	inc a

.done
	maskbits PAL_COLORS
	ld [wDebugTilesetCurColor], a
	ld e, a
	ld d, 0
	ld hl, wDebugPalette
	add hl, de
	add hl, de
	ld e, l
	ld d, h
	call $78bb ; DebugColor_CalculateRGB
	ret

Overdump2_DebugTileset_ChangeRedValue:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_DOWN
	jr nz, Overdump2_DebugTileset_NextRGBColor
	ld a, [hl]
	and PAD_UP
	jr nz, Overdump2_DebugTileset_PreviousRGBColor
	ld hl, wDebugRedChannel
	jr Overdump2_DebugTileset_UpdateRGBColor

Overdump2_DebugTileset_ChangeGreenValue:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_DOWN
	jr nz, Overdump2_DebugTileset_NextRGBColor
	ld a, [hl]
	and PAD_UP
	jr nz, Overdump2_DebugTileset_PreviousRGBColor
	ld hl, wDebugGreenChannel
	jr Overdump2_DebugTileset_UpdateRGBColor

Overdump2_DebugTileset_ChangeBlueValue:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_UP
	jr nz, Overdump2_DebugTileset_PreviousRGBColor
	ld hl, wDebugBlueChannel
	; fallthrough

Overdump2_DebugTileset_UpdateRGBColor:
	ldh a, [hJoyLast]
	and PAD_RIGHT
	jr nz, .increment
	ldh a, [hJoyLast]
	and PAD_LEFT
	jr nz, .decrement
	ret

.increment
	ld a, [hl]
	cp 31
	ret nc
	inc [hl]
	jr .done

.decrement
	ld a, [hl]
	and a
	ret z
	dec [hl]

.done
	call Overdump2_DebugTileset_CalculatePalette
	call $7cd2 ; DebugTileset_UpdatePalettes
	ret

Overdump2_DebugTileset_PreviousRGBColor:
	ld hl, wDebugTilesetRGBJumptableIndex
	dec [hl]
	ret

Overdump2_DebugTileset_NextRGBColor:
	ld hl, wDebugTilesetRGBJumptableIndex
	inc [hl]
	ret

Overdump2_DebugTileset_CalculatePalette:
	ld a, [wDebugRedChannel]
	and %00011111
	ld e, a
	ld a, [wDebugGreenChannel]
	and %0000111
	sla a
	swap a
	or e
	ld e, a
	ld a, [wDebugGreenChannel]
	and %00011000
	sla a
	swap a
	ld d, a
	ld a, [wDebugBlueChannel]
	and %00011111
	sla a
	sla a
	or d
	ld d, a
	ld a, [wDebugTilesetCurColor]
	ld c, a
	ld b, 0
	ld hl, wDebugPalette
	add hl, bc
	add hl, bc
	ld a, e
	ld [hli], a
	ld [hl], d
	ret

Overdump2_DebugTileset_PlaceCursor:
	ld a, DEBUGTEST_BLACK
	hlcoord 0, 4
	ld [hl], a
	hlcoord 0, 6
	ld [hl], a
	hlcoord 0, 8
	ld [hl], a
	hlcoord 0, 2
	ld [hl], a
	hlcoord 5, 2
	ld [hl], a
	hlcoord 10, 2
	ld [hl], a
	hlcoord 15, 2
	ld [hl], a

	ld a, [wDebugTilesetRGBJumptableIndex]
	and a
	jr z, .place_cursor
	dec a
	hlcoord 0, 4
	ld bc, 2 * SCREEN_WIDTH
	call $318d ; AddNTimes
	ld [hl], '▶'

.place_cursor
	ld a, [wDebugTilesetCurColor]
	hlcoord 0, 2
	ld bc, 5
	call $318d ; AddNTimes
	ld [hl], '▶'

	ld b, $78
	ld hl, wShadowOAM
	ld de, wDebugRedChannel
	call .placesprite
	ld de, wDebugGreenChannel
	call .placesprite
	ld de, wDebugBlueChannel
	call .placesprite
	ret

.placesprite:
	ld a, b
	ld [hli], a
	ld a, [de]
	add a
	add a
	add 3 * TILE_WIDTH
	ld [hli], a
	ld a, 16 * TILE_WIDTH
	ld [hli], a
	ld a, 5
	ld [hli], a
	ld a, 2 * TILE_WIDTH
	add b
	ld b, a
	inc c
	ret

.clearsprites:
	call $30e9 ; ClearSprites
	ret

.dummy:
	ret
