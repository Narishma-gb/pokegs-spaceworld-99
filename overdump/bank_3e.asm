; partial overdump of GetFirstPokemonHappiness
	dw $35a2 ; GetPokemonName
	ld hl, wStringBuffer1
	ld de, wStringBuffer3
	ld bc, NAME_LENGTH
	jp $3104 ; CopyBytes

Overdump__DisappearUser:
	xor a
	ldh [hBGMapMode], a
	ldh a, [hBattleTurn]
	and a
	jr z, .player
	call Overdump_GetEnemyFrontpicCoords
	jr .okay
.player
	call Overdump_GetPlayerBackpicCoords
.okay
	call ClearBox
	jr Overdump_FinishAppearDisappearUser

Overdump__AppearUser:
	xor a
	ldh [hBGMapMode], a
	ldh a, [hBattleTurn]
	and a
	jr z, .player
	call Overdump_GetEnemyFrontpicCoords
	xor a
	jr .okay
.player
	call Overdump_GetPlayerBackpicCoords
	ld a, $31
.okay
	ldh [hGraphicStartTile], a
	ld a, $13 ; PlaceGraphic
	call $2e38 ; Predef
Overdump_FinishAppearDisappearUser:
	ld a, $1
	ldh [hBGMapMode], a
	ret

Overdump_GetEnemyFrontpicCoords:
	hlcoord 12, 0
	lb bc, 7, 7
	ret

Overdump_GetPlayerBackpicCoords:
	hlcoord 2, 6
	lb bc, 6, 6
	ret
