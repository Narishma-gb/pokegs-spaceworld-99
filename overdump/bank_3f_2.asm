	; DebugColor_GFX tile IDs
	const_def $6a
	const DEBUGTEST_TICKS_1 ; $6a
	const DEBUGTEST_TICKS_2 ; $6b
	const DEBUGTEST_WHITE   ; $6c
	const DEBUGTEST_LIGHT   ; $6d
	const DEBUGTEST_DARK    ; $6e
	const DEBUGTEST_BLACK   ; $6f
	const DEBUGTEST_0       ; $70
	const DEBUGTEST_1       ; $71
	const DEBUGTEST_2       ; $72
	const DEBUGTEST_3       ; $73
	const DEBUGTEST_4       ; $74
	const DEBUGTEST_5       ; $75
	const DEBUGTEST_6       ; $76
	const DEBUGTEST_7       ; $77
	const DEBUGTEST_8       ; $78
	const DEBUGTEST_9       ; $79
	const DEBUGTEST_A       ; $7a
	const DEBUGTEST_B       ; $7b
	const DEBUGTEST_C       ; $7c
	const DEBUGTEST_D       ; $7d
	const DEBUGTEST_E       ; $7e
	const DEBUGTEST_F       ; $7f

	; DebugColorMain.Jumptable indexes
	const_def
	const DEBUGCOLORMAIN_INITSCREEN     ; 0
	const DEBUGCOLORMAIN_UPDATESCREEN   ; 1
	const DEBUGCOLORMAIN_UPDATEPALETTES ; 2
	const DEBUGCOLORMAIN_JOYPAD         ; 3
	const DEBUGCOLORMAIN_INITTMHM       ; 4
	const DEBUGCOLORMAIN_TMHMJOYPAD     ; 5

Overdump_DebugColorPicker:
	ldh a, [hCGB]
	and a
	jr nz, .cgb
	ldh a, [hSGB]
	and a
	ret z

.cgb
	ldh a, [hInMenu]
	push af
	ld a, TRUE
	ldh [hInMenu], a

	call Overdump_DebugColor_InitWindow
.loop
	ld a, [wJumptableIndex]
	bit JUMPTABLE_EXIT_F, a
	jr nz, .exit
	call Overdump_DebugColorMain
	call Overdump_DebugColor_PlaceCursor
	call DelayFrame
	jr .loop

.exit
	pop af
	ldh [hInMenu], a
	ret

Overdump_DebugColor_InitWindow:
	call DisableLCD
	call Overdump_DebugColor_InitVRAM
	call Overdump_DebugColor_LoadGFX
	call Overdump_DebugColor_InitPalettes
	call Overdump_DebugColor_InitMonOrTrainerColor
	call EnableLCD
	ld de, MUSIC_NONE
	call $3c14 ; PlayMusic

	xor a ; DEBUGCOLORMAIN_INITSCREEN
	ld [wJumptableIndex], a
	ld [wDebugColorCurMon], a
	ret

Overdump_DebugColor_InitMonOrTrainerColor:
	ld a, [wDebugColorIsTrainer]
	and a
	jr nz, Overdump_DebugColor_InitTrainerColor
	ld hl, PokemonPalettes + COLOR_SIZE * 2
	; fallthrough

Overdump_DebugColor_InitMonColor:
	ld de, wDebugOriginalColors
	ld c, NUM_POKEMON + 1
.loop
	push bc
	push hl
	call Overdump_DebugColor_InitColor
	pop hl
	ld bc, 8
	add hl, bc
	pop bc
	dec c
	jr nz, .loop
	ret

Overdump_DebugColor_InitTrainerColor:
	ld hl, TrainerPalettes
	ld de, wDebugOriginalColors
	ld c, NUM_TRAINER_CLASSES + 1
.loop
	push bc
	push hl
	call Overdump_DebugColor_InitColor
	pop hl
	ld bc, 4
	add hl, bc
	pop bc
	dec c
	jr nz, .loop
	ret

Overdump_DebugColor_InitColor:
rept 3
	ld a, BANK(PokemonPalettes)
	call $3112 ; GetFarByte
	ld [de], a
	inc de
	inc hl
endr
	ld a, BANK(PokemonPalettes)
	call $3112 ; GetFarByte
	ld [de], a
	inc de
	ret

Overdump_DebugColor_InitVRAM:
	ld a, $1
	ldh [rVBK], a
	ld hl, STARTOF(VRAM)
	ld bc, SIZEOF(VRAM)
	xor a
	call $3136 ; ByteFill

	ld a, $0
	ldh [rVBK], a
	ld hl, STARTOF(VRAM)
	ld bc, SIZEOF(VRAM)
	xor a
	call $3136 ; ByteFill

	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_AREA
	xor a
	call $3136 ; ByteFill

	hlcoord 0, 0
	ld bc, SCREEN_AREA
	xor a
	call $3136 ; ByteFill

	call $30e9 ; ClearSprites
	ret

Overdump_DebugColor_LoadGFX:
	ld hl, Overdump_DebugColor_GFX
	ld de, vTiles2 tile DEBUGTEST_TICKS_1
	ld bc, 22 tiles
	call $3104 ; CopyBytes

	ld hl, Overdump_DebugColor_UpArrowGFX
	ld de, vTiles0
	ld bc, 1 tiles
	call $3104 ; CopyBytes

	call LoadStandardFont
	ld hl, vTiles1
	ld bc, $80 tiles
.loop
	ld a, [hl]
	xor $ff
	ld [hli], a
	dec bc
	ld a, c
	or b
	jr nz, .loop
	ret

Overdump_DebugColor_InitPalettes:
	ldh a, [hCGB]
	and a
	ret z

	ld hl, Overdump_Palette_DebugBG
	ld de, wBGPals2
	ld bc, 16 palettes
	call $3104 ; CopyBytes

	ld a, BGPI_AUTOINC
	ldh [rBGPI], a
	ld hl, Overdump_Palette_DebugBG
	ld c, 8 palettes
	xor a
.bg_loop
	ldh [rBGPD], a
	dec c
	jr nz, .bg_loop

	ld a, OBPI_AUTOINC
	ldh [rOBPI], a
	ld hl, Overdump_Palette_DebugOB
	ld c, 8 palettes
.ob_loop
	ld a, [hli]
	ldh [rOBPD], a
	dec c
	jr nz, .ob_loop

	ld a, LOW(palred 20 + palgreen 20 + palblue 20)
	ld [wDebugLightColor + 0], a
	ld a, HIGH(palred 20 + palgreen 20 + palblue 20)
	ld [wDebugLightColor + 1], a
	ld a, LOW(palred 10 + palgreen 10 + palblue 10)
	ld [wDebugDarkColor + 0], a
	ld a, HIGH(palred 10 + palgreen 10 + palblue 10)
	ld [wDebugDarkColor + 1], a
	ret

Overdump_Palette_DebugBG:
	; white
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 00, 00, 00

	; red
	RGB 31, 00, 00
	RGB 31, 00, 00
	RGB 31, 00, 00
	RGB 00, 00, 00

	; green
	RGB 00, 31, 00
	RGB 00, 31, 00
	RGB 00, 31, 00
	RGB 00, 00, 00

	; blue
	RGB 00, 00, 31
	RGB 00, 00, 31
	RGB 00, 00, 31
	RGB 00, 00, 00

	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 00, 00, 00

	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 00, 00, 00

	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 00, 00, 00

	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 00, 00, 00

Overdump_Palette_DebugOB:
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 00, 00, 00

	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 00, 00, 00

	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 00, 00, 00

	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 00, 00, 00

	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 00, 00, 00

	; red
	RGB 31, 31, 31
	RGB 31, 00, 00
	RGB 31, 00, 00
	RGB 00, 00, 00

	; green
	RGB 31, 31, 31
	RGB 00, 31, 00
	RGB 00, 31, 00
	RGB 00, 00, 00

	; blue
	RGB 31, 31, 31
	RGB 00, 00, 31
	RGB 00, 00, 31
	RGB 00, 00, 00

Overdump_DebugColorMain:
	call JoyTextDelay
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_SELECT
	jr nz, .NextMon
	ld a, [hl]
	and PAD_START
	jr nz, .PreviousMon
	jumptable .Jumptable, wJumptableIndex

.NextMon:
	call Overdump_DebugColor_BackupSpriteColors
	call .SetMaxNum
	ld e, a
	ld a, [wDebugColorCurMon]
	inc a
	cp e
	jr c, .SwitchMon
	xor a
	jr .SwitchMon

.PreviousMon:
	call Overdump_DebugColor_BackupSpriteColors
	ld a, [wDebugColorCurMon]
	dec a
	cp -1
	jr nz, .SwitchMon
	call .SetMaxNum
	dec a

.SwitchMon:
	ld [wDebugColorCurMon], a
	ld a, DEBUGCOLORMAIN_INITSCREEN
	ld [wJumptableIndex], a
	ret

.SetMaxNum:
	ld a, [wDebugColorIsTrainer]
	and a
	jr nz, .trainer

	ld a, NUM_POKEMON
	ret
.trainer
	ld a, NUM_TRAINER_CLASSES
	ret

.Jumptable:
	dw Overdump_DebugColor_InitScreen
	dw Overdump_DebugColor_UpdateScreen
	dw Overdump_DebugColor_UpdatePalettes
	dw Overdump_DebugColor_Joypad
	dw Overdump_DebugColor_InitTMHM
	dw Overdump_DebugColor_TMHMJoypad

Overdump_DebugColor_InitScreen:
	xor a
	ldh [hBGMapMode], a
	hlcoord 0, 0
	ld bc, SCREEN_AREA
	ld a, DEBUGTEST_BLACK
	call $3136 ; ByteFill
	hlcoord 1, 3
	lb bc, 7, 18
	ld a, DEBUGTEST_WHITE
	call Overdump_DebugColor_FillBoxWithByte
	hlcoord 11, 0
	lb bc, 2, 3
	ld a, DEBUGTEST_LIGHT
	call Overdump_DebugColor_FillBoxWithByte
	hlcoord 16, 0
	lb bc, 2, 3
	ld a, DEBUGTEST_DARK
	call Overdump_DebugColor_FillBoxWithByte
	call Overdump_DebugColor_LoadRGBMeter
	call Overdump_DebugColor_SetRGBMeter
	ld a, [wDebugColorCurMon]
	inc a
	ld [wCurPartySpecies], a
	ld [wTextDecimalByte], a
	hlcoord 0, 1
	ld de, wTextDecimalByte
	lb bc, PRINTNUM_LEADINGZEROS | 1, 3
	call $3221 ; PrintNum
	ld a, [wDebugColorIsTrainer]
	and a
	jr nz, .trainer

	ld a, UNOWN_A
	ld [wUnownLetter], a
	call $35a2 ; GetPokemonName
	hlcoord 4, 1
	call PlaceString
	xor a
	ld [wBoxAlignment], a
	hlcoord 2, 3
	call $38C9 ; _PrepMonFrontpic
	ld de, vTiles2 tile $31
	ld a, $3d ; GetMonBackpic
	call $2e38 ; Predef
	ld a, $31
	ldh [hGraphicStartTile], a
	hlcoord 12, 4
	lb bc, 6, 6
	ld a, $13 ; PlaceGraphic
	call $2e38 ; Predef
	jr .done

.trainer
	ld a, [wTextDecimalByte]
	ld [wTrainerClass], a
	callfar GetTrainerAttributes
	ld de, wStringBuffer1
	hlcoord 4, 1
	call PlaceString
	ld de, vTiles2
	callfar GetTrainerPic
	xor a
	ld [wTempEnemyMonSpecies], a
	ldh [hGraphicStartTile], a
	hlcoord 2, 3
	lb bc, 7, 7
	ld a, $13 ; PlaceGraphic
	call $2e38 ; Predef

.done
	ld a, DEBUGCOLORMAIN_UPDATESCREEN
	ld [wJumptableIndex], a
	ret

Overdump_DebugColor_LoadRGBMeter:
	decoord 0, 11, wAttrmap
	hlcoord 2, 11
	ld a, 1
	call .load_meter
	decoord 0, 13, wAttrmap
	hlcoord 2, 13
	ld a, 2
	call .load_meter
	decoord 0, 15, wAttrmap
	hlcoord 2, 15
	ld a, 3
.load_meter:
	push af
	ld a, DEBUGTEST_TICKS_1
	ld [hli], a
	ld bc, 15
	ld a, DEBUGTEST_TICKS_2
	call $3136 ; ByteFill
	ld l, e
	ld h, d
	pop af
	ld bc, 20 * 2
	call $3136 ; ByteFill
	ret

Overdump_DebugColor_SetRGBMeter:
	ld a, [wDebugColorCurMon]
	inc a
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	ld de, wDebugOriginalColors
	add hl, de
	ld de, wDebugMiddleColors
	ld bc, 4
	call $3104 ; CopyBytes
	xor a
	ld [wDebugColorRGBJumptableIndex], a
	ld [wDebugColorCurColor], a
	ld de, wDebugLightColor
	call Overdump_DebugColor_CalculateRGB
	ret

Overdump_DebugColor_UpdateScreen:
	ldh a, [hCGB]
	and a
	jr z, .sgb

	ld a, 2
	ldh [hBGMapMode], a
	call DelayFrame
	call DelayFrame
	call DelayFrame

.sgb
	call $33d6 ; WaitBGMap

	ld a, DEBUGCOLORMAIN_UPDATEPALETTES
	ld [wJumptableIndex], a
	ret

Overdump_DebugColor_UpdatePalettes:
	ldh a, [hCGB]
	and a
	jr z, .sgb

	ld hl, wBGPals2
	ld de, wDebugMiddleColors
	ld c, 1
	call Overdump_DebugColor_LoadPalettes_White_Col1_Col2_Black

	hlcoord 10, 2
	ld de, wDebugLightColor
	call Overdump_DebugColor_PrintHexColor
	hlcoord 15, 2
	ld de, wDebugDarkColor
	call Overdump_DebugColor_PrintHexColor

	ld a, TRUE
	ldh [hCGBPalUpdate], a

	ld a, DEBUGCOLORMAIN_JOYPAD
	ld [wJumptableIndex], a
	ret

.sgb
	ld hl, wSGBPals
	ld a, 1
	ld [hli], a
	ld a, LOW(PALRGB_WHITE)
	ld [hli], a
	ld a, HIGH(PALRGB_WHITE)
	ld [hli], a
	ld a, [wDebugLightColor + 0]
	ld [hli], a
	ld a, [wDebugLightColor + 1]
	ld [hli], a
	ld a, [wDebugDarkColor + 0]
	ld [hli], a
	ld a, [wDebugDarkColor + 1]
	ld [hli], a
	xor a
	ld [hli], a
	ld [hli], a
	ld [hl], a

	ld hl, wSGBPals
	call Overdump_DebugColor_PushSGBPals

	hlcoord 10, 2
	ld de, wDebugLightColor
	call Overdump_DebugColor_PrintHexColor
	hlcoord 15, 2
	ld de, wDebugDarkColor
	call Overdump_DebugColor_PrintHexColor

	ld a, DEBUGCOLORMAIN_JOYPAD
	ld [wJumptableIndex], a
	ret

Overdump_DebugColor_PrintHexColor:
	inc hl
	inc hl
	inc hl
	ld a, [de]
	call .place_tile
	ld a, [de]
	swap a
	call .place_tile
	inc de
	ld a, [de]
	call .place_tile
	ld a, [de]
	swap a
.place_tile:
	and $f
	add DEBUGTEST_0
	ld [hld], a
	ret

Overdump_DebugColor_Joypad:
	ldh a, [hJoyLast]
	and PAD_B
	jr nz, .tmhm

	ld a, [wDebugColorRGBJumptableIndex]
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

.tmhm
	ld a, DEBUGCOLORMAIN_INITTMHM
	ld [wJumptableIndex], a
	ret

.PointerTable:
	dw Overdump_DebugColor_SelectColorBox
	dw Overdump_DebugColor_ChangeRedValue
	dw Overdump_DebugColor_ChangeGreenValue
	dw Overdump_DebugColor_ChangeBlueValue

Overdump_DebugColor_SelectColorBox:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_DOWN
	jr nz, Overdump_DebugColor_NextRGBColor
	ld a, [hl]
	and PAD_LEFT
	jr nz, .light
	ld a, [hl]
	and PAD_RIGHT
	jr nz, .dark
	ret

.light
	xor a ; FALSE
	ld [wDebugColorCurColor], a
	ld de, wDebugLightColor
	call Overdump_DebugColor_CalculateRGB
	ret

.dark
	ld a, TRUE
	ld [wDebugColorCurColor], a
	ld de, wDebugDarkColor
	call Overdump_DebugColor_CalculateRGB
	ret

Overdump_DebugColor_ChangeRedValue:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_DOWN
	jr nz, Overdump_DebugColor_NextRGBColor
	ld a, [hl]
	and PAD_UP
	jr nz, Overdump_DebugColor_PreviousRGBColor
	ld hl, wDebugRedChannel
	jr Overdump_DebugColor_UpdateRGBColor

Overdump_DebugColor_ChangeGreenValue:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_DOWN
	jr nz, Overdump_DebugColor_NextRGBColor
	ld a, [hl]
	and PAD_UP
	jr nz, Overdump_DebugColor_PreviousRGBColor
	ld hl, wDebugGreenChannel
	jr Overdump_DebugColor_UpdateRGBColor

Overdump_DebugColor_ChangeBlueValue:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_UP
	jr nz, Overdump_DebugColor_PreviousRGBColor
	ld hl, wDebugBlueChannel
	; fallthrough

Overdump_DebugColor_UpdateRGBColor:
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
	call Overdump_DebugColor_CalculatePalette
	ld a, DEBUGCOLORMAIN_UPDATEPALETTES
	ld [wJumptableIndex], a
	ret

Overdump_DebugColor_PreviousRGBColor:
	ld hl, wDebugColorRGBJumptableIndex
	dec [hl]
	ret

Overdump_DebugColor_NextRGBColor:
	ld hl, wDebugColorRGBJumptableIndex
	inc [hl]
	ret

Overdump_DebugColor_InitTMHM:
	hlcoord 0, 10
	ld bc, SCREEN_WIDTH * 8
	ld a, DEBUGTEST_BLACK
	call $3136 ; ByteFill
	hlcoord 2, 12
	ld de, Overdump_DebugColor_AreYouFinishedString
	call PlaceString
	ld a, DEBUGCOLORMAIN_TMHMJOYPAD
	ld [wJumptableIndex], a
	ret

Overdump_DebugColor_TMHMJoypad:
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_B
	jr nz, .cancel
	ld a, [hl]
	and PAD_A
	jr nz, .exit
	ret

.cancel
	ld a, DEBUGCOLORMAIN_INITSCREEN
	ld [wJumptableIndex], a
	ret

.exit
	ld hl, wJumptableIndex
	set JUMPTABLE_EXIT_F, [hl]
	ret

Overdump_DebugColor_CalculatePalette:
	ld a, [wDebugRedChannel]
	and %00011111
	ld e, a
	ld a, [wDebugGreenChannel]
	and %00000111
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
	ld a, [wDebugColorCurColor]
	and a
	jr z, .light

	ld a, e
	ld [wDebugDarkColor + 0], a
	ld a, d
	ld [wDebugDarkColor + 1], a
	ret

.light
	ld a, e
	ld [wDebugLightColor + 0], a
	ld a, d
	ld [wDebugLightColor + 1], a
	ret

Overdump_DebugColor_CalculateRGB:
	ld a, [de]
	and %00011111
	ld [wDebugRedChannel], a
	ld a, [de]
	and %11100000
	swap a
	srl a
	ld b, a
	inc de
	ld a, [de]
	and %00000011
	swap a
	srl a
	or b
	ld [wDebugGreenChannel], a
	ld a, [de]
	and %01111100
	srl a
	srl a
	ld [wDebugBlueChannel], a
	ret

Overdump_DebugColor_BackupSpriteColors:
	ld a, [wDebugColorCurMon]
	inc a
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	ld de, wDebugOriginalColors
	add hl, de
	ld e, l
	ld d, h
	ld hl, wDebugMiddleColors
	ld bc, 4
	call $3104 ; CopyBytes
	ret

Overdump_DebugColor_LoadPalettes_White_Col1_Col2_Black:
.loop
	ld a, LOW(PALRGB_WHITE)
	ld [hli], a
	ld a, HIGH(PALRGB_WHITE)
	ld [hli], a
rept 4
	ld a, [de]
	inc de
	ld [hli], a
endr
	xor a
	ld [hli], a
	ld [hli], a
	dec c
	jr nz, .loop
	ret

Overdump_DebugColor_FillBoxWithByte:
.row
	push bc
	push hl
.col
	ld [hli], a
	dec c
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	ret

Overdump_DebugColor_PushSGBPals:
	ld a, [wJoypadDisable]
	push af
	set JOYPAD_DISABLE_SGB_TRANSFER_F, a
	ld [wJoypadDisable], a
	call Overdump__DebugColor_PushSGBPals
	pop af
	ld [wJoypadDisable], a
	ret

Overdump__DebugColor_PushSGBPals:
	ld a, [hl]
	and $7
	ret z
	ld b, a
.loop
	push bc
	xor a ; JOYP_SGB_START
	ldh [rJOYP], a
	ld a, JOYP_SGB_FINISH
	ldh [rJOYP], a
	ld b, 16
.loop2
	ld e, 8
	ld a, [hli]
	ld d, a
.loop3
	bit 0, d
	ld a, JOYP_SGB_ONE
	jr nz, .okay
	ld a, JOYP_SGB_ZERO
.okay
	ldh [rJOYP], a
	ld a, JOYP_SGB_FINISH
	ldh [rJOYP], a
	rr d
	dec e
	jr nz, .loop3
	dec b
	jr nz, .loop2
	ld a, JOYP_SGB_ZERO
	ldh [rJOYP], a
	ld a, JOYP_SGB_FINISH
	ldh [rJOYP], a
	ld de, 7000
.wait
	nop
	nop
	nop
	dec de
	ld a, d
	or e
	jr nz, .wait
	pop bc
	dec b
	jr nz, .loop
	ret

Overdump_DebugColor_PlaceCursor:
	ld a, DEBUGTEST_BLACK
	hlcoord 10, 0
	ld [hl], a
	hlcoord 15, 0
	ld [hl], a
	hlcoord 1, 11
	ld [hl], a
	hlcoord 1, 13
	ld [hl], a
	hlcoord 1, 15
	ld [hl], a

	ld a, [wJumptableIndex]
	cp DEBUGCOLORMAIN_JOYPAD
	jr nz, .clearsprites

	ld a, [wDebugColorRGBJumptableIndex]
	and a
	jr z, .place_cursor
	dec a
	hlcoord 1, 11
	ld bc, 2 * SCREEN_WIDTH
	call $318d ; AddNTimes
	ld [hl], '▶'

.place_cursor
	ld a, [wDebugColorCurColor]
	and a
	jr z, .light

	hlcoord 15, 0
	jr .place
.light
	hlcoord 10, 0
.place
	ld [hl], '▶'

	ld b, $70
	ld c, 5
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
	xor a
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, 2 * TILE_WIDTH
	add b
	ld b, a
	inc c
	ret

.clearsprites:
	call $30e9 ; ClearSprites
	ret

Overdump_DebugColor_AreYouFinishedString:
	db   "おわりますか？"
	next "はい．．．", DEBUGTEST_A
	next "いいえ．．", DEBUGTEST_B
	db   "@"

Overdump_DebugColor_UpArrowGFX:
INCBIN "gfx/debug/up_arrow.2bpp"

Overdump_DebugColor_GFX:
INCBIN "gfx/debug/color_test.2bpp"

Overdump_TilesetColorPicker:
	ldh a, [hCGB]
	and a
	ret z
	ldh a, [hInMenu]
	push af
	ld a, $1
	ldh [hInMenu], a
	call .InitMenu
.loop
	call JoyTextDelay
	ldh a, [hJoyLast]
	and PAD_START
	jr nz, .quit
	call Overdump_DebugColorMain2
	ldh a, [hWY]
	cp $90
	call nz, Overdump_DebugTileset_PlaceCursor
	call DelayFrame
	jr .loop
.quit
	ld a, $90
	ldh [hWY], a
	pop af
	ldh [hInMenu], a
	ret

.InitMenu:
	xor a
	ld [wJumptableIndex], a
	ld [wDebugTilesetCurPalette], a
	ld [wDebugTilesetRGBJumptableIndex], a
	ld [wDebugTilesetCurColor], a
	ldh [hMapAnims], a
	call $30e9 ; ClearSprites
	call $1f8a ; LoadOverworldTilemapAndAttrmapPals
	call $33e0 ; WaitBGMap2
	xor a
	ldh [hBGMapMode], a
	ld de, Overdump_DebugColor_GFX
	ld hl, vTiles2 tile DEBUGTEST_TICKS_1
	lb bc, BANK(Overdump_DebugColor_GFX), 22
	call Request2bpp
	ld de, Overdump_DebugColor_UpArrowGFX
	ld hl, vTiles1
	lb bc, BANK(Overdump_DebugColor_UpArrowGFX), 1
	call Request2bpp
	ld a, HIGH(vBGMap1)
	ldh [hBGMapAddress + 1], a
	hlcoord 0, 0
	ld bc, SCREEN_AREA
	ld a, DEBUGTEST_BLACK
	call $3136 ; ByteFill
	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_AREA
	ld a, PAL_BG_TEXT
	call $3136 ; ByteFill
	decoord 1, 1, 0
	ld a, DEBUGTEST_WHITE
	call Overdump_DebugTileset_DrawColorSwatch
	decoord 6, 1, 0
	ld a, DEBUGTEST_LIGHT
	call Overdump_DebugTileset_DrawColorSwatch
	decoord 11, 1, 0
	ld a, DEBUGTEST_DARK
	call Overdump_DebugTileset_DrawColorSwatch
	decoord 16, 1, 0
	ld a, DEBUGTEST_BLACK
	call Overdump_DebugTileset_DrawColorSwatch
	call Overdump_DebugTileset_LoadRGBMeter
	call Overdump_DebugTileset_LoadPalettes
	call $33e0 ; WaitBGMap2
	ld [wJumptableIndex], a
	ld a, $40
	ldh [hWY], a
	ret

Overdump_DebugTileset_DrawColorSwatch:
	hlcoord 0, 0
	call Overdump__DebugColor_DrawSwatch

Overdump_DebugColor_DrawAttributeSwatch:
	ld a, [wDebugTilesetCurPalette]
	hlcoord 0, 0, wAttrmap
	; fallthrough

Overdump__DebugColor_DrawSwatch:
	add hl, de
rept 4
	ld [hli], a
endr
rept 2
	ld bc, SCREEN_WIDTH - 4
	add hl, bc
rept 4
	ld [hli], a
endr
endr
	ret

Overdump_DebugTileset_LoadRGBMeter:
	hlcoord 2, 4
	call .Place
	hlcoord 2, 6
	call .Place
	hlcoord 2, 8
.Place:
	ld a, DEBUGTEST_TICKS_1
	ld [hli], a
	ld bc, 15
	ld a, DEBUGTEST_TICKS_2
	call $3136 ; ByteFill
	ret

Overdump_DebugTileset_LoadPalettes:
	ld a, [wDebugTilesetCurPalette]
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, wBGPals1
	add hl, de
	ld de, wDebugPalette
	ld bc, 1 palettes
	call $3104 ; CopyBytes
	ld de, wDebugPalette
	call Overdump_DebugColor_CalculateRGB
	ret

Overdump_DebugColorMain2:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_SELECT
	jr nz, .next_palette
	ld a, [hl]
	and PAD_B
	jr nz, .cancel
	call Overdump_DebugTileset_Joypad
	ret

.next_palette
	ld hl, wDebugTilesetCurPalette
	ld a, [hl]
	inc a
	and OAM_PALETTE
	cp PAL_BG_TEXT
	jr nz, .palette_ok
	xor a ; PAL_BG_GRAY
.palette_ok
	ld [hl], a
	decoord 1, 1, 0
	call Overdump_DebugColor_DrawAttributeSwatch
	decoord 6, 1, 0
	call Overdump_DebugColor_DrawAttributeSwatch
	decoord 11, 1, 0
	call Overdump_DebugColor_DrawAttributeSwatch
	decoord 16, 1, 0
	call Overdump_DebugColor_DrawAttributeSwatch
	ld hl, wBGPals2
	ld a, [wDebugTilesetCurPalette]
	ld bc, 1 palettes
	call $318d ; AddNTimes
	ld de, wDebugPalette
	ld bc, 1 palettes
	call $3104 ; CopyBytes
	ld a, 2
	ldh [hBGMapMode], a
	ld c, 3
	call DelayFrames
	ld a, 1
	ldh [hBGMapMode], a
	ret

.cancel
	call $30e9 ; ClearSprites
	ldh a, [hWY]
	xor %11010000
	ldh [hWY], a
	ret

Overdump_DebugTileset_UpdatePalettes:
	ld hl, wBGPals2
	ld a, [wDebugTilesetCurPalette]
	ld bc, 1 palettes
	call $318d ; AddNTimes
	ld e, l
	ld d, h
	ld hl, wDebugPalette
	ld bc, 1 palettes
	call $3104 ; CopyBytes

	hlcoord 1, 0
	ld de, wDebugWhiteTileColor
	call Overdump_DebugColor_PrintHexColor
	hlcoord 6, 0
	ld de, wDebugLightTileColor
	call Overdump_DebugColor_PrintHexColor
	hlcoord 11, 0
	ld de, wDebugDarkTileColor
	call Overdump_DebugColor_PrintHexColor
	hlcoord 16, 0
	ld de, wDebugBlackTileColor
	call Overdump_DebugColor_PrintHexColor

	ld a, TRUE
	ldh [hCGBPalUpdate], a

	call DelayFrame
	ret

Overdump_DebugTileset_Joypad:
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
	dw Overdump_DebugTileset_SelectColorBox
	dw Overdump_DebugTileset_ChangeRedValue
	dw Overdump_DebugTileset_ChangeGreenValue
	dw Overdump_DebugTileset_ChangeBlueValue

Overdump_DebugTileset_SelectColorBox:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_DOWN
	jr nz, Overdump_DebugTileset_NextRGBColor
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
	call Overdump_DebugColor_CalculateRGB
	ret

Overdump_DebugTileset_ChangeRedValue:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_DOWN
	jr nz, Overdump_DebugTileset_NextRGBColor
	ld a, [hl]
	and PAD_UP
	jr nz, Overdump_DebugTileset_PreviousRGBColor
	ld hl, wDebugRedChannel
	jr Overdump_DebugTileset_UpdateRGBColor

Overdump_DebugTileset_ChangeGreenValue:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_DOWN
	jr nz, Overdump_DebugTileset_NextRGBColor
	ld a, [hl]
	and PAD_UP
	jr nz, Overdump_DebugTileset_PreviousRGBColor
	ld hl, wDebugGreenChannel
	jr Overdump_DebugTileset_UpdateRGBColor

Overdump_DebugTileset_ChangeBlueValue:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_UP
	jr nz, Overdump_DebugTileset_PreviousRGBColor
	ld hl, wDebugBlueChannel
	; fallthrough

Overdump_DebugTileset_UpdateRGBColor:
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
	call Overdump_DebugTileset_CalculatePalette
	call Overdump_DebugTileset_UpdatePalettes
	ret

Overdump_DebugTileset_PreviousRGBColor:
	ld hl, wDebugTilesetRGBJumptableIndex
	dec [hl]
	ret

Overdump_DebugTileset_NextRGBColor:
	ld hl, wDebugTilesetRGBJumptableIndex
	inc [hl]
	ret

Overdump_DebugTileset_CalculatePalette:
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

Overdump_DebugTileset_PlaceCursor:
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
