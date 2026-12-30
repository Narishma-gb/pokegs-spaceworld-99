Overdump__AnimateTileset::
	ld a, [wTilesetAnim]
	ld e, a
	ld a, [wTilesetAnim + 1]
	ld d, a

	ldh a, [hTileAnimFrame]
	ld l, a
	inc a
	ldh [hTileAnimFrame], a

	ld h, 0
	add hl, hl
	add hl, hl
	add hl, de

	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl

	ld a, [hli]
	ld h, [hl]
	ld l, a

	jp hl

MACRO tileframe
	if _NARG == 2
		dw \2 ; argument
	else
		dw 0
	endc
	dw \1 ; function
ENDM

Overdump_Tileset0Anim::
Overdump_TilesetJohtoModernAnim::
Overdump_TilesetKantoAnim::
Overdump_TilesetParkAnim::
Overdump_TilesetForestAnim::
	tileframe Overdump_AnimateWaterTile,        vTiles2 tile $14
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_AnimateWaterPalette
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_AnimateFlowerTile
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_StandingTileFrame8
	tileframe Overdump_DoneTileAnimation

Overdump_TilesetJohtoAnim:
	tileframe Overdump_AnimateWaterTile,        vTiles2 tile $14
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_AnimateWaterPalette
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_AnimateFlowerTile
	tileframe Overdump_AnimateWhirlpoolTile,    Overdump_WhirlpoolFrames1
	tileframe Overdump_AnimateWhirlpoolTile,    Overdump_WhirlpoolFrames2
	tileframe Overdump_AnimateWhirlpoolTile,    Overdump_WhirlpoolFrames3
	tileframe Overdump_AnimateWhirlpoolTile,    Overdump_WhirlpoolFrames4
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_StandingTileFrame8
	tileframe Overdump_DoneTileAnimation

Overdump_UnusedTilesetAnim1:
	tileframe Overdump_ReadTileToAnimBuffer,    vTiles2 tile $03
	tileframe Overdump_ScrollTileRightLeft,     wTileAnimBuffer
	tileframe Overdump_WriteTileFromAnimBuffer, vTiles2 tile $03
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_AnimateFlowerTile
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_DoneTileAnimation

Overdump_TilesetPortAnim:
	tileframe Overdump_ReadTileToAnimBuffer,    vTiles2 tile $14
	tileframe Overdump_ScrollTileRightLeft,     wTileAnimBuffer
	tileframe Overdump_WriteTileFromAnimBuffer, vTiles2 tile $14
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_DoneTileAnimation

Overdump_TilesetEliteFourRoomAnim:
	tileframe Overdump_AnimateLavaBubbleTile2
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_AnimateLavaBubbleTile1
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_StandingTileFrame8
	tileframe Overdump_DoneTileAnimation

Overdump_UnusedTilesetAnim3:
	tileframe Overdump_ReadTileToAnimBuffer,    vTiles2 tile $53
	tileframe Overdump_ScrollTileDown,          wTileAnimBuffer
	tileframe Overdump_ScrollTileDown,          wTileAnimBuffer
	tileframe Overdump_WriteTileFromAnimBuffer, vTiles2 tile $53
	tileframe Overdump_ReadTileToAnimBuffer,    vTiles2 tile $03
	tileframe Overdump_ScrollTileRightLeft,     wTileAnimBuffer
	tileframe Overdump_WriteTileFromAnimBuffer, vTiles2 tile $03
	tileframe Overdump_ReadTileToAnimBuffer,    vTiles2 tile $53
	tileframe Overdump_ScrollTileDown,          wTileAnimBuffer
	tileframe Overdump_ScrollTileDown,          wTileAnimBuffer
	tileframe Overdump_WriteTileFromAnimBuffer, vTiles2 tile $53
	tileframe Overdump_DoneTileAnimation

Overdump_UnusedTilesetAnim4:
	tileframe Overdump_ReadTileToAnimBuffer,    vTiles2 tile $54
	tileframe Overdump_ScrollTileDown,          wTileAnimBuffer
	tileframe Overdump_ScrollTileDown,          wTileAnimBuffer
	tileframe Overdump_WriteTileFromAnimBuffer, vTiles2 tile $54
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_ReadTileToAnimBuffer,    vTiles2 tile $03
	tileframe Overdump_ScrollTileRightLeft,     wTileAnimBuffer
	tileframe Overdump_WriteTileFromAnimBuffer, vTiles2 tile $03
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_ReadTileToAnimBuffer,    vTiles2 tile $54
	tileframe Overdump_ScrollTileDown,          wTileAnimBuffer
	tileframe Overdump_ScrollTileDown,          wTileAnimBuffer
	tileframe Overdump_WriteTileFromAnimBuffer, vTiles2 tile $54
	tileframe Overdump_DoneTileAnimation

Overdump_TilesetCaveAnim:
Overdump_TilesetDarkCaveAnim:
	tileframe Overdump_ReadTileToAnimBuffer,    vTiles2 tile $14
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_ScrollTileRightLeft,     wTileAnimBuffer
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_WriteTileFromAnimBuffer, vTiles2 tile $14
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_AnimateWaterPalette
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_ReadTileToAnimBuffer,    vTiles2 tile $40
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_ScrollTileDown,          wTileAnimBuffer
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_ScrollTileDown,          wTileAnimBuffer
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_ScrollTileDown,          wTileAnimBuffer
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_WriteTileFromAnimBuffer, vTiles2 tile $40
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_DoneTileAnimation

Overdump_TilesetIcePathAnim:
	tileframe Overdump_ReadTileToAnimBuffer,    vTiles2 tile $35
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_ScrollTileRightLeft,     wTileAnimBuffer
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_WriteTileFromAnimBuffer, vTiles2 tile $35
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_AnimateWaterPalette
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_ReadTileToAnimBuffer,    vTiles2 tile $31
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_ScrollTileDown,          wTileAnimBuffer
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_ScrollTileDown,          wTileAnimBuffer
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_ScrollTileDown,          wTileAnimBuffer
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_WriteTileFromAnimBuffer, vTiles2 tile $31
	tileframe Overdump_FlickeringCaveEntrancePalette
	tileframe Overdump_DoneTileAnimation

Overdump_TilesetTowerAnim:
	tileframe Overdump_AnimateTowerPillarTile,  Overdump_TowerPillarTilePointer9
	tileframe Overdump_AnimateTowerPillarTile,  Overdump_TowerPillarTilePointer10
	tileframe Overdump_AnimateTowerPillarTile,  Overdump_TowerPillarTilePointer7
	tileframe Overdump_AnimateTowerPillarTile,  Overdump_TowerPillarTilePointer8
	tileframe Overdump_AnimateTowerPillarTile,  Overdump_TowerPillarTilePointer5
	tileframe Overdump_AnimateTowerPillarTile,  Overdump_TowerPillarTilePointer6
	tileframe Overdump_AnimateTowerPillarTile,  Overdump_TowerPillarTilePointer3
	tileframe Overdump_AnimateTowerPillarTile,  Overdump_TowerPillarTilePointer4
	tileframe Overdump_AnimateTowerPillarTile,  Overdump_TowerPillarTilePointer1
	tileframe Overdump_AnimateTowerPillarTile,  Overdump_TowerPillarTilePointer2
	tileframe Overdump_StandingTileFrame
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_DoneTileAnimation

Overdump_UnusedTilesetAnim5:
	tileframe Overdump_ReadTileToAnimBuffer,    vTiles2 tile $4f
	tileframe Overdump_ScrollTileRightLeft,     wTileAnimBuffer
	tileframe Overdump_WriteTileFromAnimBuffer, vTiles2 tile $4f
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_DoneTileAnimation

Overdump_TilesetHouseAnim:
Overdump_TilesetPlayersHouseAnim:
Overdump_TilesetPokecenterAnim:
Overdump_TilesetGateAnim:
Overdump_TilesetLabAnim:
Overdump_TilesetFacilityAnim:
Overdump_TilesetMartAnim:
Overdump_TilesetMansionAnim:
Overdump_TilesetGameCornerAnim:
Overdump_TilesetTraditionalHouseAnim:
Overdump_TilesetTrainStationAnim:
Overdump_TilesetChampionsRoomAnim:
Overdump_TilesetLighthouseAnim:
Overdump_TilesetPlayersRoomAnim:
Overdump_TilesetRuinsOfAlphAnim:
Overdump_TilesetRadioTowerAnim:
Overdump_TilesetUndergroundAnim:
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_WaitTileAnimation
	tileframe Overdump_DoneTileAnimation

Overdump_DoneTileAnimation:
	xor a
	ldh [hTileAnimFrame], a
	jp FillBGMap0WithBlack

Overdump_WaitTileAnimation:
	ret

Overdump_StandingTileFrame8:
	ld a, [wTileAnimationTimer]
	inc a
	and %111
	ld [wTileAnimationTimer], a
	ret

Overdump_ScrollTileRightLeft:
	ld a, [wTileAnimationTimer]
	inc a
	and %111
	ld [wTileAnimationTimer], a
	and %100
	jr nz, Overdump_ScrollTileLeft
	jr Overdump_ScrollTileRight

Overdump_ScrollTileUpDown:
	ld a, [wTileAnimationTimer]
	inc a
	and %111
	ld [wTileAnimationTimer], a
	and %100
	jr nz, Overdump_ScrollTileDown
	jr Overdump_ScrollTileUp

Overdump_ScrollTileLeft:
	ld h, d
	ld l, e
	ld c, TILE_SIZE / 4
.loop
rept 4
	ld a, [hl]
	rlca
	ld [hli], a
endr
	dec c
	jr nz, .loop
	ret

Overdump_ScrollTileRight:
	ld h, d
	ld l, e
	ld c, TILE_SIZE / 4
.loop
rept 4
	ld a, [hl]
	rrca
	ld [hli], a
endr
	dec c
	jr nz, .loop
	ret

Overdump_ScrollTileUp:
	ld h, d
	ld l, e
	ld d, [hl]
	inc hl
	ld e, [hl]
	ld bc, TILE_SIZE - 2
	add hl, bc
	ld a, TILE_SIZE / 4
.loop
	ld c, [hl]
	ld [hl], e
	dec hl
	ld b, [hl]
	ld [hl], d
	dec hl
	ld e, [hl]
	ld [hl], c
	dec hl
	ld d, [hl]
	ld [hl], b
	dec hl
	dec a
	jr nz, .loop
	ret

Overdump_ScrollTileDown:
	ld h, d
	ld l, e
	ld de, TILE_SIZE - 2
	push hl
	add hl, de
	ld d, [hl]
	inc hl
	ld e, [hl]
	pop hl
	ld a, TILE_SIZE / 4
.loop
	ld b, [hl]
	ld [hl], d
	inc hl
	ld c, [hl]
	ld [hl], e
	inc hl
	ld d, [hl]
	ld [hl], b
	inc hl
	ld e, [hl]
	ld [hl], c
	inc hl
	dec a
	jr nz, .loop
	ret

Overdump_AnimateWaterTile:
	ld hl, sp+0
	ld b, h
	ld c, l

	ld a, [wTileAnimationTimer]
	and %110

	add a
	add a
	add a
	add LOW(.WaterTileFrames)
	ld l, a
	ld a, 0
	adc HIGH(.WaterTileFrames)
	ld h, a

	ld sp, hl
	ld l, e
	ld h, d
	jp Overdump_WriteTile

.WaterTileFrames:
	INCBIN "gfx/tilesets/water/water.2bpp"

Overdump_AnimateFlowerTile:
	ld hl, sp+0
	ld b, h
	ld c, l

	ld a, [wTileAnimationTimer]
	and %10

	ld e, a
	ldh a, [hCGB]
	and 1
	add e

	swap a
	ld e, a
	ld d, 0
	ld hl, .FlowerTileFrames
	add hl, de

	ld sp, hl
	ld hl, vTiles2 tile $03
	jp Overdump_WriteTile

.FlowerTileFrames:
	INCBIN "gfx/tilesets/flower/dmg_1.2bpp"
	INCBIN "gfx/tilesets/flower/cgb_1.2bpp"
	INCBIN "gfx/tilesets/flower/dmg_2.2bpp"
	INCBIN "gfx/tilesets/flower/cgb_2.2bpp"

Overdump_AnimateLavaBubbleTile1:
	ld hl, sp+0
	ld b, h
	ld c, l

	ld a, [wTileAnimationTimer]
	and %110

	srl a
	inc a
	inc a
	and %011

	swap a
	ld e, a
	ld d, 0
	ld hl, Overdump_LavaBubbleTileFrames
	add hl, de

	ld sp, hl
	ld hl, vTiles2 tile $5b
	jp Overdump_WriteTile

Overdump_AnimateLavaBubbleTile2:
	ld hl, sp+0
	ld b, h
	ld c, l

	ld a, [wTileAnimationTimer]
	and %110

	add a
	add a
	add a
	ld e, a
	ld d, 0
	ld hl, Overdump_LavaBubbleTileFrames
	add hl, de

	ld sp, hl
	ld hl, vTiles2 tile $38
	jp Overdump_WriteTile

Overdump_LavaBubbleTileFrames:
	INCBIN "gfx/tilesets/lava/1.2bpp"
	INCBIN "gfx/tilesets/lava/2.2bpp"
	INCBIN "gfx/tilesets/lava/3.2bpp"
	INCBIN "gfx/tilesets/lava/4.2bpp"

Overdump_AnimateTowerPillarTile:
	ld hl, sp+0
	ld b, h
	ld c, l

	ld a, [wTileAnimationTimer]
	and %111

	ld hl, .TowerPillarTileFrameOffsets
	add l
	ld l, a
	ld a, 0
	adc h
	ld h, a
	ld a, [hl]

	ld l, e
	ld h, d
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl

	add [hl]
	inc hl
	ld h, [hl]
	ld l, a
	ld a, 0
	adc h
	ld h, a

	ld sp, hl
	ld l, e
	ld h, d
	jr Overdump_WriteTile

.TowerPillarTileFrameOffsets:
	db 0 tiles
	db 1 tiles
	db 2 tiles
	db 3 tiles
	db 4 tiles
	db 3 tiles
	db 2 tiles
	db 1 tiles

Overdump_StandingTileFrame:
	ld hl, wTileAnimationTimer
	inc [hl]
	ret

Overdump_AnimateWhirlpoolTile:
	ld hl, sp+0
	ld b, h
	ld c, l

	ld l, e
	ld h, d
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl

	ld a, [wTileAnimationTimer]
	and %11

	swap a
	add [hl]
	inc hl
	ld h, [hl]
	ld l, a
	ld a, 0
	adc h
	ld h, a

	ld sp, hl
	ld l, e
	ld h, d
	jr Overdump_WriteTile

Overdump_WriteTileFromAnimBuffer:
	ld hl, sp+0
	ld b, h
	ld c, l

	ld hl, wTileAnimBuffer
	ld sp, hl
	ld h, d
	ld l, e
	jr Overdump_WriteTile

Overdump_ReadTileToAnimBuffer:
	ld hl, sp+0
	ld b, h
	ld c, l

	ld h, d
	ld l, e
	ld sp, hl
	ld hl, wTileAnimBuffer
	; fallthrough

Overdump_WriteTile:
	pop de
	ld [hl], e
	inc hl
	ld [hl], d
rept (TILE_SIZE - 2) / 2
	pop de
	inc hl
	ld [hl], e
	inc hl
	ld [hl], d
endr

	ld h, b
	ld l, c
	ld sp, hl
	ret

Overdump_AnimateWaterPalette:
	ldh a, [hCGB]
	and a
	ret z

	ldh a, [rBGP]
	cp %11100100
	ret nz

	ld a, [wTileAnimationTimer]
	ld l, a
	and 1
	ret nz

	ld a, BGPI_AUTOINC palette PAL_BG_WATER color 0
	ldh [rBGPI], a

	ld a, l
	and %110
	jr z, .color0
	cp %100
	jr z, .color2

	ld hl, wBGPals1 palette PAL_BG_WATER color 1
	ld a, [hli]
	ldh [rBGPD], a
	ld a, [hli]
	ldh [rBGPD], a
	ret

.color0
	ld hl, wBGPals1 palette PAL_BG_WATER color 0
	ld a, [hli]
	ldh [rBGPD], a
	ld a, [hli]
	ldh [rBGPD], a
	ret

.color2
	ld hl, wBGPals1 palette PAL_BG_WATER color 2
	ld a, [hli]
	ldh [rBGPD], a
	ld a, [hli]
	ldh [rBGPD], a
	ret

Overdump_FlickeringCaveEntrancePalette:
	ldh a, [hCGB]
	and a
	ret z

	ldh a, [rBGP]
	cp %11100100
	ret nz

	ld a, [wTimeOfDayPalset]
	cp DARKNESS_PALSET
	ret nz

	ld a, BGPI_AUTOINC palette PAL_BG_YELLOW color 0
	ldh [rBGPI], a

	ldh a, [hVBlankCounter]
	and %10
	jr nz, .color1

	ld hl, wBGPals1 palette PAL_BG_YELLOW color 0
	jr .okay

.color1
	ld hl, wBGPals1 palette PAL_BG_YELLOW color 1

.okay
	ld a, [hli]
	ldh [rBGPD], a
	ld a, [hli]
	ldh [rBGPD], a
	ret

Overdump_TowerPillarTilePointer1:  dw vTiles2 tile $2d, Overdump_TowerPillarTile1
Overdump_TowerPillarTilePointer2:  dw vTiles2 tile $2f, Overdump_TowerPillarTile2
Overdump_TowerPillarTilePointer3:  dw vTiles2 tile $3d, Overdump_TowerPillarTile3
Overdump_TowerPillarTilePointer4:  dw vTiles2 tile $3f, Overdump_TowerPillarTile4
Overdump_TowerPillarTilePointer5:  dw vTiles2 tile $3c, Overdump_TowerPillarTile5
Overdump_TowerPillarTilePointer6:  dw vTiles2 tile $2c, Overdump_TowerPillarTile6
Overdump_TowerPillarTilePointer7:  dw vTiles2 tile $4d, Overdump_TowerPillarTile7
Overdump_TowerPillarTilePointer8:  dw vTiles2 tile $4f, Overdump_TowerPillarTile8
Overdump_TowerPillarTilePointer9:  dw vTiles2 tile $5d, Overdump_TowerPillarTile9
Overdump_TowerPillarTilePointer10: dw vTiles2 tile $5f, Overdump_TowerPillarTile10

Overdump_TowerPillarTile1:  INCBIN "gfx/tilesets/tower-pillar/1.2bpp"
Overdump_TowerPillarTile2:  INCBIN "gfx/tilesets/tower-pillar/2.2bpp"
Overdump_TowerPillarTile3:  INCBIN "gfx/tilesets/tower-pillar/3.2bpp"
Overdump_TowerPillarTile4:  INCBIN "gfx/tilesets/tower-pillar/4.2bpp"
Overdump_TowerPillarTile5:  INCBIN "gfx/tilesets/tower-pillar/5.2bpp"
Overdump_TowerPillarTile6:  INCBIN "gfx/tilesets/tower-pillar/6.2bpp"
Overdump_TowerPillarTile7:  INCBIN "gfx/tilesets/tower-pillar/7.2bpp"
Overdump_TowerPillarTile8:  INCBIN "gfx/tilesets/tower-pillar/8.2bpp"
Overdump_TowerPillarTile9:  INCBIN "gfx/tilesets/tower-pillar/9.2bpp"
Overdump_TowerPillarTile10: INCBIN "gfx/tilesets/tower-pillar/10.2bpp"

Overdump_WhirlpoolFrames1: dw vTiles2 tile $32, Overdump_WhirlpoolTiles1
Overdump_WhirlpoolFrames2: dw vTiles2 tile $33, Overdump_WhirlpoolTiles2
Overdump_WhirlpoolFrames3: dw vTiles2 tile $42, Overdump_WhirlpoolTiles3
Overdump_WhirlpoolFrames4: dw vTiles2 tile $43, Overdump_WhirlpoolTiles4

Overdump_WhirlpoolTiles1: INCBIN "gfx/tilesets/whirlpool/1.2bpp"
Overdump_WhirlpoolTiles2: INCBIN "gfx/tilesets/whirlpool/2.2bpp"
Overdump_WhirlpoolTiles3: INCBIN "gfx/tilesets/whirlpool/3.2bpp"
Overdump_WhirlpoolTiles4: INCBIN "gfx/tilesets/whirlpool/4.2bpp"

Overdump_Debug_UpdateToolgear:
pushc toolgear

	ld a, [wUnusedReanchorBGMapFlags]
	bit 0, a
	ret z
	hlbgcoord 0, 1, wDebugToolgearBuffer
	ld bc, SCREEN_WIDTH
	ld a, '　'
	call $3136 ; ByteFill
	ld hl, wd55c
	bit 0, [hl]
	jr z, .Clock

	ld hl, wXCoord
	debgcoord 4, 1, wDebugToolgearBuffer
	ld c, 1
	call .PrintCoord

	ld hl, wYCoord
	debgcoord 8, 1, wDebugToolgearBuffer
	ld c, 1
	call .PrintCoord
	ret

.Clock
	ld hl, wCurDay
	debgcoord 0, 1, wDebugToolgearBuffer
	call .PrintNum
	ld a, '：'
	ldbgcoord_a 4, 1, wDebugToolgearBuffer

	ld hl, hHours
	debgcoord 5, 1, wDebugToolgearBuffer
	call .PrintNum
	ld a, '：'
	ldbgcoord_a 7, 1, wDebugToolgearBuffer

	ld hl, hMinutes
	debgcoord 8, 1, wDebugToolgearBuffer
	call .PrintNum

	ld hl, hSeconds
	debgcoord 11, 1, wDebugToolgearBuffer
	call .PrintNum

	call $34dd ; GetWeekday
	add '日'
	ldbgcoord_a 14, 1, wDebugToolgearBuffer

	ld a, '⚡'
	ldbgcoord_a 16, 1, wDebugToolgearBuffer
	inc a ; '☎'
	ldbgcoord_a 17, 1, wDebugToolgearBuffer

	ldh a, [hSeconds]
	and 1
	ret z
	ret

.PrintCoord:
	ld a, [hli]
	ld b, a
	swap a
	call .PrintDigit
	ld a, b
	call .PrintDigit
	dec c
	jr nz, .PrintCoord
	ret

.PrintNum:
	ld a, [hli]
	ld b, 0
.mod
	inc b
	sub 10
	jr nc, .mod
	dec b
	add 10
	push af
	ld a, b
	call .PrintDigit
	pop af
	call .PrintDigit
	ret

.PrintDigit:
	and %1111
	add '０'
	ld [de], a
	inc de
	ret

popc

Overdump_NPCTrade::
	ld a, e
	ld [wJumptableIndex], a
	call Overdump_Trade_GetDialog
	ld b, CHECK_FLAG
	call Overdump_TradeFlagAction
	ld a, TRADE_DIALOG_AFTER
	jr nz, .done

	ld a, TRADE_DIALOG_INTRO
	call Overdump_PrintTradeText

	call $1bc3 ; YesNoBox
	ld a, TRADE_DIALOG_CANCEL
	jr c, .done

	ld b, PARTYMENUACTION_GIVE_MON
	farcall SelectTradeOrDayCareMon
	ld a, TRADE_DIALOG_CANCEL
	jr c, .done

	ld e, NPCTRADE_GIVEMON
	call Overdump_GetTradeAttr
	ld a, [wCurPartySpecies]
	cp [hl]
	ld a, TRADE_DIALOG_WRONG
	jr nz, .done

	call Overdump_CheckTradeGender
	ld a, TRADE_DIALOG_WRONG
	jr c, .done

	ld b, SET_FLAG
	call Overdump_TradeFlagAction

	ld hl, Overdump_NPCTradeCableText
	call PrintText

	call Overdump_DoNPCTrade
	call .TradeAnimation
	call Overdump_GetTradeMonNames

	ld hl, Overdump_TradedForText
	call PrintText

	call Overdump_RestartMapMusic

	ld a, TRADE_DIALOG_COMPLETE

.done
	call Overdump_PrintTradeText
	ret

.TradeAnimation:
	call $2f7d ; DisableSpriteUpdates
	ld a, [wJumptableIndex]
	push af
	ld a, [wTradeDialog]
	push af
	ld a, $1e ; TradeAnimation
	call $2e38 ; Predef
	pop af
	ld [wTradeDialog], a
	pop af
	ld [wJumptableIndex], a
	call $2c58 ; ReturnToMapWithSpeechTextbox
	ret

Overdump_CheckTradeGender:
	xor a
	ld [wMonType], a

	ld e, NPCTRADE_GENDER
	call Overdump_GetTradeAttr
	ld a, [hl]
	and a ; TRADE_GENDER_EITHER
	jr z, .matching
	cp TRADE_GENDER_MALE
	jr z, .check_male
	; TRADE_GENDER_FEMALE
	farcall GetGender
	jr nz, .not_matching
	jr .matching

.check_male
	farcall GetGender
	jr z, .not_matching

.matching
	and a
	ret

.not_matching
	scf
	ret

Overdump_TradeFlagAction:
	ld hl, wTradeFlags
	ld a, [wJumptableIndex]
	ld c, a
	ld a, $03 ; SmallFarFlagAction
	call $2e38 ; Predef
	ld a, c
	and a
	ret

Overdump_Trade_GetDialog:
	ld e, NPCTRADE_DIALOG
	call Overdump_GetTradeAttr
	ld a, [hl]
	ld [wTradeDialog], a
	ret

Overdump_DoNPCTrade:
	ld e, NPCTRADE_GIVEMON
	call Overdump_GetTradeAttr
	ld a, [hl]
	ld [wPlayerTrademonSpecies], a

	ld e, NPCTRADE_GETMON
	call Overdump_GetTradeAttr
	ld a, [hl]
	ld [wOTTrademonSpecies], a

	ld a, [wPlayerTrademonSpecies]
	ld de, wPlayerTrademonSpeciesName
	call Overdump_GetTradeMonName
	call Overdump_CopyTradeName

	ld a, [wOTTrademonSpecies]
	ld de, wOTTrademonSpeciesName
	call Overdump_GetTradeMonName
	call Overdump_CopyTradeName

	ld hl, wPartyMonOTs
	ld bc, NAME_LENGTH
	call Overdump_Trade_GetAttributeOfCurrentPartymon
	ld de, wPlayerTrademonOTName
	call Overdump_CopyTradeName

	ld hl, wPlayerName
	ld de, wPlayerTrademonSenderName
	call Overdump_CopyTradeName

	ld hl, wPartyMon1ID
	ld bc, PARTYMON_STRUCT_LENGTH
	call Overdump_Trade_GetAttributeOfCurrentPartymon
	ld de, wPlayerTrademonID
	call Overdump_Trade_CopyTwoBytes

	ld hl, wPartyMon1DVs
	ld bc, PARTYMON_STRUCT_LENGTH
	call Overdump_Trade_GetAttributeOfCurrentPartymon
	ld de, wPlayerTrademonDVs
	call Overdump_Trade_CopyTwoBytes

	ld hl, wPartyMon1Level
	ld bc, PARTYMON_STRUCT_LENGTH
	call Overdump_Trade_GetAttributeOfCurrentPartymon
	ld a, [hl]
	ld [wCurPartyLevel], a
	ld a, [wOTTrademonSpecies]
	ld [wCurPartySpecies], a
	xor a
	ld [wMonType], a ; PARTYMON
	ld [wPokemonWithdrawDepositParameter], a ; REMOVE_PARTY

	ld hl, $62c3 ; RemoveMonFromPartyOrBox
	ld a, BANK(RemoveMonFromPartyOrBox)
	rst FarCall
	ld a, $06 ; TryAddMonToParty
	call $2e38 ; Predef

	ld e, NPCTRADE_NICKNAME
	call Overdump_GetTradeAttr
	ld de, wOTTrademonNickname
	call Overdump_Trade_CopyFourCharString

	ld hl, wPartyMonNicknames
	ld bc, NAME_LENGTH
	call Overdump_Trade_GetAttributeOfLastPartymon
	ld hl, wOTTrademonNickname
	call Overdump_CopyTradeName

	ld e, NPCTRADE_OT_NAME
	call Overdump_GetTradeAttr
	push hl
	ld de, wOTTrademonOTName
	call Overdump_Trade_CopyThreeCharString
	pop hl
	ld de, wOTTrademonSenderName
	call Overdump_Trade_CopyThreeCharString

	ld hl, wPartyMonOTs
	ld bc, NAME_LENGTH
	call Overdump_Trade_GetAttributeOfLastPartymon
	ld hl, wOTTrademonOTName
	call Overdump_CopyTradeName

	ld e, NPCTRADE_DVS
	call Overdump_GetTradeAttr
	ld de, wOTTrademonDVs
	call Overdump_Trade_CopyTwoBytes

	ld hl, wPartyMon1DVs
	ld bc, PARTYMON_STRUCT_LENGTH
	call Overdump_Trade_GetAttributeOfLastPartymon
	ld hl, wOTTrademonDVs
	call Overdump_Trade_CopyTwoBytes

	ld e, NPCTRADE_OT_ID
	call Overdump_GetTradeAttr
	ld de, wOTTrademonID + 1
	call Overdump_Trade_CopyTwoBytesReverseEndian

	ld hl, wPartyMon1ID
	ld bc, PARTYMON_STRUCT_LENGTH
	call Overdump_Trade_GetAttributeOfLastPartymon
	ld hl, wOTTrademonID
	call Overdump_Trade_CopyTwoBytes

	ld e, NPCTRADE_ITEM
	call Overdump_GetTradeAttr
	push hl
	ld hl, wPartyMon1Item
	ld bc, PARTYMON_STRUCT_LENGTH
	call Overdump_Trade_GetAttributeOfLastPartymon
	pop hl
	ld a, [hl]
	ld [de], a
	ret

Overdump_GetTradeAttr:
	ld d, 0
	push de
	ld a, [wJumptableIndex]
	and $f
	swap a
	ld e, a
	ld d, 0
	ld hl, Overdump_NPCTrades
	add hl, de
	pop de
	add hl, de
	ret

Overdump_Trade_GetAttributeOfCurrentPartymon:
	ld a, [wCurPartyMon]
	call $318d ; AddNTimes
	ret

Overdump_Trade_GetAttributeOfLastPartymon:
	ld a, [wPartyCount]
	dec a
	call $318d ; AddNTimes
	ld e, l
	ld d, h
	ret

Overdump_GetTradeMonName:
	push de
	ld [wNamedObjectIndex], a
	call $3587 ; GetBasePokemonName
	ld hl, wStringBuffer1
	pop de
	ret

Overdump_CopyTradeName:
	ld bc, NAME_LENGTH
	call $3104 ; CopyBytes
	ret

Overdump_Trade_CopyFourCharString:
	ld bc, 4
	call $3104 ; CopyBytes
	ld a, '@'
	ld [de], a
	ret

Overdump_Trade_CopyThreeCharString:
	ld bc, 3
	call $3104 ; CopyBytes
	ld a, '@'
	ld [de], a
	ret

Overdump_Trade_CopyTwoBytes:
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	ret

Overdump_Trade_CopyTwoBytesReverseEndian:
	ld a, [hli]
	ld [de], a
	dec de
	ld a, [hl]
	ld [de], a
	ret

Overdump_GetTradeMonNames:
	ld e, NPCTRADE_GETMON
	call Overdump_GetTradeAttr
	ld a, [hl]
	call Overdump_GetTradeMonName

	ld de, wStringBuffer2
	call Overdump_CopyTradeName

	ld e, NPCTRADE_GIVEMON
	call Overdump_GetTradeAttr
	ld a, [hl]
	call Overdump_GetTradeMonName

	ld de, wMonOrItemNameBuffer
	call Overdump_CopyTradeName

	ld hl, wStringBuffer1
.loop
	ld a, [hli]
	cp '@'
	jr nz, .loop

	dec hl
	push hl
	ld e, NPCTRADE_GENDER
	call Overdump_GetTradeAttr
	ld a, [hl]
	pop hl
	and a ; TRADE_GENDER_EITHER
	ret z
	cp TRADE_GENDER_MALE
	ld a, '♂'
	jr z, .done
	; TRADE_GENDER_FEMALE
	ld a, '♀'
.done
	ld [hli], a
	ld [hl], '@'
	ret

MACRO npctrade
; dialog set, requested mon, offered mon, nickname, dvs, item, OT ID, OT name, gender requested
	db \1, \2, \3
	dname \4, NAME_LENGTH - 2
	db \5, \6, \7
	dw \8
	dname \9, NAME_LENGTH - 3
	db \<10>
ENDM

Overdump_NPCTrades:
	npctrade TRADE_DIALOGSET_COLLECTOR, DROWZEE,    MACHOP,     "きんにく", $00, $80, GOLD_BERRY,   37460, "ナオキ", TRADE_GENDER_EITHER
	npctrade TRADE_DIALOGSET_COLLECTOR, BELLSPROUT, ONIX,       "ブルブル", $00, $80, BITTER_BERRY, 48926, "コンタ", TRADE_GENDER_EITHER
	npctrade TRADE_DIALOGSET_HAPPY,     KRABBY,     VOLTORB,    "ビリー",   $00, $80, PRZCUREBERRY, 29189,  "ゲン", TRADE_GENDER_EITHER
	npctrade TRADE_DIALOGSET_NEWBIE,    DRAGONAIR,  RHYDON,     "ドンドコ",  $00, $80, BITTER_BERRY, 00283, "ミサコ", TRADE_GENDER_FEMALE
	npctrade TRADE_DIALOGSET_HAPPY,     KADABRA,    RAPIDASH,   "カケアシ", $00, $80, BURNT_BERRY,  15616, "デンジ", TRADE_GENDER_EITHER
	npctrade TRADE_DIALOGSET_NEWBIE,    CHANSEY,    AERODACTYL, "プッチー",  $00, $80, GOLD_BERRY,   26491, "キヨミ", TRADE_GENDER_EITHER

Overdump_PrintTradeText:
	push af
	call Overdump_GetTradeMonNames
	pop af
	ld e, a
	ld d, 0
	ld hl, Overdump_TradeTexts
rept 6
	add hl, de
endr
	ld a, [wTradeDialog]
	ld e, a
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call PrintText
	ret

Overdump_TradeTexts:
; TRADE_DIALOG_INTRO
	dw Overdump_NPCTradeIntroText1
	dw Overdump_NPCTradeIntroText2
	dw Overdump_NPCTradeIntroText3
; TRADE_DIALOG_CANCEL
	dw Overdump_NPCTradeCancelText1
	dw Overdump_NPCTradeCancelText2
	dw Overdump_NPCTradeCancelText3
; TRADE_DIALOG_WRONG
	dw Overdump_NPCTradeWrongText1
	dw Overdump_NPCTradeWrongText2
	dw Overdump_NPCTradeWrongText3
; TRADE_DIALOG_COMPLETE
	dw Overdump_NPCTradeCompleteText1
	dw Overdump_NPCTradeCompleteText2
	dw Overdump_NPCTradeCompleteText3
; TRADE_DIALOG_AFTER
	dw Overdump_NPCTradeAfterText1
	dw Overdump_NPCTradeAfterText2
	dw Overdump_NPCTradeAfterText3

Overdump_NPCTradeCableText:
	text "じゃあ"
	line "ケーブルを　つないで<⋯>と"
	prompt

Overdump_TradedForText:
	text "<PLAYER>は　@"
	text_ram wMonOrItemNameBuffer
	text "と"
	line "@"
	text_ram wStringBuffer2
	text "を　こうかんした！@"
	text_asm
	ld de, MUSIC_NONE
	call $3c14 ; PlayMusic
	call DelayFrame
	ld hl, .done
	ret

.done
	sound_dex_fanfare_80_109
	text_pause
	text_end

Overdump_NPCTradeIntroText1:
	text "ボク　#　あつめてるんだ！"
	line "キミは　@"
	text_ram wStringBuffer1
	text "を　もってる？"

	para "ボクの　@"
	text_ram wStringBuffer2
	text "と"
	line "こうかん　しようよ？"
	done

Overdump_NPCTradeCancelText1:
	text "とりかえて　くれないの？"
	line "ちぇっ　がっかりだなあ<⋯>"
	done

Overdump_NPCTradeWrongText1:
	text "あれ<⋯>？"
	line "@"
	text_ram wStringBuffer1
	text "じゃ　ないよ"
	cont "ちぇっ　ざんねんだなあ<⋯>"
	done

Overdump_NPCTradeCompleteText1:
	text "やったあ！"
	line "@"
	text_ram wStringBuffer1
	text "<GA>てにはいった！"
	cont "サンキュー！"
	done

Overdump_NPCTradeAfterText1:
	text "やあっ！"
	line "ボクと　とりかえた　@"
	text_ram wStringBuffer2
	text_start
	cont "げんき？"
	done

Overdump_NPCTradeIntroText2:
	text "なあ　きみ<⋯>"
	line "さがしてる　#<GA>いるんだ"

	para "もし　@"
	text_ram wStringBuffer1
	text "を　もってたら"
	line "わしの　@"
	text_ram wStringBuffer2
	text "と"
	cont "こうかん　してくれないか？"
	done

Overdump_NPCTradeCancelText2:
	text "キミも　もってないのか<⋯>"
	line "ざんねんだなあ<⋯>"
	done

Overdump_NPCTradeWrongText2:
	text_ram wStringBuffer1
	text "を　もってないのか？"
	line "じゃあ　しょうがないね<⋯>"
	done

Overdump_NPCTradeCompleteText2:
	text "おお！"
	line "ありがとう！"

	para "やっと　@"
	text_ram wStringBuffer1
	text "が"
	line "てに　はいったよ！"
	done

Overdump_NPCTradeAfterText2:
	text "おお！"

	para "キミから　もらった@"
	text_ram wMonOrItemNameBuffer
	text "は"
	line "すごく　げんきだよ！"
	done

Overdump_NPCTradeIntroText3:
	text_ram wMonOrItemNameBuffer
	text "って　かわいいわよね！"
	line "でも　わたし　もってないの<⋯>"
	cont "あなた　@"
	text_ram wStringBuffer1
	text "　もってる？"

	para "わたしの　@"
	text_ram wStringBuffer2
	text "と"
	line "こうかん　しましょうよ！"
	done

Overdump_NPCTradeCancelText3:
	text "こうかんして　くれないの？"
	line "えーっ<⋯>　がっかり<⋯>"
	done

Overdump_NPCTradeWrongText3:
	text_ram wStringBuffer1
	text "じゃ　ないわよ　それ"
	line "つかまえたら　とりかえてね！"
	done

Overdump_NPCTradeCompleteText3:
	text "わあ！　ありがとうっ！"
	line "@"
	text_ram wMonOrItemNameBuffer
	text "　ほしかったのっ！"
	done

Overdump_NPCTradeAfterText3:
	text "こうかんした　@"
	text_ram wStringBuffer2
	text "　げんき？"
	line "@"
	text_ram wMonOrItemNameBuffer
	text "は　すっごく　かわいいわ！"
	done

; Constants for momitem offsets
rsreset
DEF MOMITEM_TRIGGER rb 3 ; 0
DEF MOMITEM_COST    rb 3 ; 3
DEF MOMITEM_KIND    rb   ; 6
DEF MOMITEM_ITEM    rb   ; 7
DEF MOMITEM_SIZE EQU _RS ; 8

; momitem kind values
	const_def 1
	const MOM_ITEM
	const MOM_DOLL

Overdump_MomTriesToBuySomething::
	ld a, [wMapReentryScriptQueueFlag]
	and a
	ret nz
	call $2dc7 ; GetMapPhoneService
	and a
	ret nz
	xor a
	ld [wWhichMomItemSet], a
	call Overdump_CheckBalance_MomItem2
	ret nc
	call Overdump_Mom_GiveItemOrDoll
	ret nc
	ld b, BANK(.Script)
	ld de, .Script
	ld a, BANK(LoadMemScript)
	ld hl, $7a78 ; LoadMemScript
	rst FarCall
	scf
	ret

.Script:
	callasm .ASMFunction
	farsjump Script_ReceivePhoneCall

.ASMFunction:
	call Overdump_MomBuysItem_DeductFunds
	call Overdump_Mom_GetScriptPointer
	ld a, [wWhichMomItemSet]
	and a
	jr nz, .ok
	ld hl, wWhichMomItem
	inc [hl]
.ok
	ld a, PHONE_MOM
	ld [wCurCaller], a
	ld bc, wCallerContact
	ld hl, PHONE_CONTACT_TRAINER_CLASS
	add hl, bc
	ld [hl], TRAINER_NONE
	inc hl
	ld [hl], PHONE_MOM
	ld hl, PHONE_CONTACT_SCRIPT2_BANK
	add hl, bc
	ld a, BANK(Overdump_Mom_GetScriptPointer)
	ld [hli], a
	ld a, e
	ld [hli], a
	ld a, d
	ld [hl], a
	ret

Overdump_CheckBalance_MomItem2:
	ld a, [wWhichMomItem]
	cp (Overdump_MomItems_2.End - Overdump_MomItems_2) / MOMITEM_SIZE
	jr nc, .nope
	call Overdump_GetItemFromMom
	assert MOMITEM_TRIGGER == 0
	ld a, [hli]
	ldh [hMoneyTemp], a
	ld a, [hli]
	ldh [hMoneyTemp + 1], a
	ld a, [hli]
	ldh [hMoneyTemp + 2], a
	ld de, wMomsMoney
	ld bc, hMoneyTemp
	farcall CompareMoney
	jr nc, .have_enough_money

.nope
	jr .check_have_2300

.have_enough_money
	scf
	ret

.check_have_2300
	ld hl, hMoneyTemp
	ld [hl], HIGH(MOM_MONEY >> 8)
	inc hl
	ld [hl], HIGH(MOM_MONEY)
	inc hl
	ld [hl], LOW(MOM_MONEY)
.loop
	ld de, wMomItemTriggerBalance
	ld bc, wMomsMoney
	farcall CompareMoney
	jr z, .exact
	jr nc, .less_than
	call .AddMoney
	jr .loop

.less_than
	xor a
	ret

.exact
	call .AddMoney
	ld a, (Overdump_MomItems_1.End - Overdump_MomItems_1) / MOMITEM_SIZE
	call $30b1 ; RandomRange
	inc a
	ld [wWhichMomItemSet], a
	scf
	ret

.AddMoney:
	ld de, wMomItemTriggerBalance
	ld bc, hMoneyTemp
	farcall AddMoney
	ret

Overdump_MomBuysItem_DeductFunds:
	call Overdump_GetItemFromMom
	ld de, MOMITEM_COST
	add hl, de
	ld a, [hli]
	ldh [hMoneyTemp], a
	ld a, [hli]
	ldh [hMoneyTemp + 1], a
	ld a, [hli]
	ldh [hMoneyTemp + 2], a
	ld de, wMomsMoney
	ld bc, hMoneyTemp
	farcall TakeMoney
	ret

Overdump_Mom_GiveItemOrDoll:
	call Overdump_GetItemFromMom
	ld de, MOMITEM_KIND
	add hl, de
	ld a, [hli]
	cp MOM_ITEM
	jr z, .not_doll
	assert MOMITEM_KIND + 1 == MOMITEM_ITEM
	ld a, [hl]
	ld c, a
	ld b, 1
	ld a, BANK(DecorationFlagAction_c)
	ld hl, $7420 ; DecorationFlagAction_c
	rst FarCall
	scf
	ret

.not_doll
	ld a, [hl]
	ld [wCurItem], a
	ld a, 1
	ld [wItemQuantityChange], a
	ld hl, wNumPCItems
	call $3066 ; ReceiveItem
	ret

Overdump_Mom_GetScriptPointer:
	call Overdump_GetItemFromMom
	ld de, MOMITEM_KIND
	add hl, de
	ld a, [hli]
	ld de, .ItemScript
	cp MOM_ITEM
	ret z
	ld de, .DollScript
	ret

.ItemScript:
	writetext Overdump_MomHiHowAreYouText
	writetext Overdump_MomFoundAnItemText
	writetext Overdump_MomBoughtWithYourMoneyText
	writetext Overdump_MomItsInPCText
	end

.DollScript:
	writetext Overdump_MomHiHowAreYouText
	writetext Overdump_MomFoundADollText
	writetext Overdump_MomBoughtWithYourMoneyText
	writetext Overdump_MomItsInYourRoomText
	end

Overdump_GetItemFromMom:
	ld a, [wWhichMomItemSet]
	and a
	jr z, .zero
	dec a
	ld de, Overdump_MomItems_1
	jr .GetFromList1

.zero
	ld a, [wWhichMomItem]
	cp (Overdump_MomItems_2.End - Overdump_MomItems_2) / MOMITEM_SIZE
	jr c, .ok
	xor a

.ok
	ld de, Overdump_MomItems_2

.GetFromList1:
	ld l, a
	ld h, 0
	assert MOMITEM_SIZE == 8
rept 3
	add hl, hl
endr
	add hl, de
	ret

MACRO momitem
; money to trigger, cost, kind, item
	bigdt \1, \2
	db \3, \4
ENDM

Overdump_MomItems_1:
	momitem      0,   600, MOM_ITEM, SUPER_POTION
	momitem      0,    90, MOM_ITEM, ANTIDOTE
	momitem      0,   180, MOM_ITEM, POKE_BALL
	momitem      0,   450, MOM_ITEM, ESCAPE_ROPE
	momitem      0,   500, MOM_ITEM, GREAT_BALL
.End

Overdump_MomItems_2:
	momitem    900,   600, MOM_ITEM, SUPER_POTION
	momitem   4000,   270, MOM_ITEM, REPEL
	momitem   7000,   600, MOM_ITEM, SUPER_POTION
	momitem  10000,  1800, MOM_DOLL, DECO_CHARMANDER_DOLL
	momitem  15000,  3000, MOM_ITEM, MOON_STONE
	momitem  19000,   600, MOM_ITEM, SUPER_POTION
	momitem  30000,  4800, MOM_DOLL, DECO_CLEFAIRY_DOLL
	momitem  40000,   900, MOM_ITEM, HYPER_POTION
	momitem  50000,  8000, MOM_DOLL, DECO_PIKACHU_DOLL
	momitem 100000, 22800, MOM_DOLL, DECO_BIG_SNORLAX_DOLL
.End

	bigdt 0

Overdump_MomHiHowAreYouText:
	text "もしもし"
	line "<PLAYER>　げんき？"
	prompt

Overdump_MomFoundAnItemText:
	text "きょう　おかいものに　いったら"
	line "よさそうな　どうぐが　うってたから"
	prompt

Overdump_MomBoughtWithYourMoneyText:
	text "<PLAYER>の　おかねで"
	line "かっちゃった！　ごめんね！"
	prompt

Overdump_MomItsInPCText:
	text "でも　<PC>に　いれておいたから"
	line "つかってね！　きっと　やくにたつわ！"
	done

Overdump_MomFoundADollText:
	text "きょう　おかいものに　いったら"

	para "すっごく　かわいい"
	line "ぬいぐるみが　うってたから<⋯>"
	prompt

Overdump_MomItsInYourRoomText:
	text "でも　へやにおいたから　みてね！"
	line "きっと　きにいると　おもうわ！"
	done
