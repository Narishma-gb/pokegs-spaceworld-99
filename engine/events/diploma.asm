AnimateUnusedPikachu:
	ret

AnimateUnusedPikachu2: ; unreferenced
	ret

_Diploma:
	call PlaceDiplomaOnScreen
	call WaitPressAorB_BlinkCursor
	ret

PlaceDiplomaOnScreen:
	call ClearBGPalettes
	call ClearTilemap
	call ClearSprites
	call DisableLCD
	ld hl, DiplomaGFX
	ld de, vTiles2
	call Decompress

	hlcoord 0, 0
	call DiplomaDrawHorizontalBorder
	hlcoord 0, 0
	call DiplomaDrawVerticalBorder
	hlcoord 19, 0
	call DiplomaDrawVerticalBorder
	ld a, $0
	hlcoord 0, 0
	ld [hl], a
	hlcoord 19, 0
	ld [hl], a

	ld de, .Title
	hlcoord 6, 1
	lb bc, 3, 8
	call DiplomaCopyBox

	ld de, .Player
	hlcoord 3, 5
	call PlaceString
	ld de, .Sama
	hlcoord 15, 5
	call PlaceString
	ld de, wPlayerName
	hlcoord 9, 5
	call PlaceString
	ld de, .Certification
	hlcoord 2, 8
	call PlaceString
	ld de, .GameFreak
	hlcoord 11, 16
	call PlaceString
	call EnableLCD
	call WaitBGMap
	ld b, SCGB_DIPLOMA
	call GetSGBLayout
	call SetDefaultBGPAndOBP
	call DelayFrame
	ret

.Title:
INCBIN "gfx/diploma/title.tilemap"

.Player:
	db "プレイヤー@"

.Sama:
	db "さま@"

.Certification:
	db   "あなたは　#ずかんを"
	next "みごと　かんせい　させました！"
	next "その　いだいな　こうせきを"
	next "しょうめい　します"
	db   "@"

.GameFreak:
	db "ゲームフリーク@"

PrintDiplomaPage2:
	hlcoord 0, 0
	ld bc, SCREEN_AREA
	ld a, '　'
	call ByteFill

	hlcoord 0, 17
	call DiplomaDrawHorizontalBorder
	hlcoord 0, 0
	call DiplomaDrawVerticalBorder
	hlcoord 19, 0
	call DiplomaDrawVerticalBorder
	ld a, $0
	hlcoord 0, 17
	ld [hl], a
	hlcoord 19, 17
	ld [hl], a

	ld de, .Pikachu
	hlcoord 6, 2
	lb bc, 10, 12
	call DiplomaCopyBox
	ld de, .Congratulations
	hlcoord 5, 13
	lb bc, 1, 11
	call DiplomaCopyBox

	ld de, .PlayTime
	hlcoord 3, 15
	call PlaceString
	hlcoord 11, 15
	ld de, wGameTimeHours
	lb bc, PRINTNUM_LEFTALIGN | 1, 3
	call PrintNum
	ld [hl], $6f ; colon
	inc hl
	ld de, wGameTimeMinutes
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2
	call PrintNum
	ret

.Pikachu:
INCBIN "gfx/diploma/pikachu.tilemap"

.Congratulations:
INCBIN "gfx/diploma/congratulations.tilemap"

.PlayTime:
	db "プレイじかん@"

DiplomaCopyBox:
.column
	push bc
	push hl
.row
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .row
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .column
	ret

DiplomaDrawHorizontalBorder:
	ld c, SCREEN_WIDTH / 2
.loop
	ld [hl], $2
	inc hl
	ld [hl], $1
	inc hl
	dec c
	jr nz, .loop
	ret

DiplomaDrawVerticalBorder:
	ld c, SCREEN_HEIGHT / 2
	ld de, SCREEN_WIDTH
.loop
	ld [hl], $4
	add hl, de
	ld [hl], $3
	add hl, de
	dec c
	jr nz, .loop
	ret

DiplomaGFX:
INCBIN "gfx/diploma/diploma.2bpp.lz"
