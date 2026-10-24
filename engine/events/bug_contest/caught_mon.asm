BugContest_SetCaughtContestMon:
	ld a, [wTempEnemyMonSpecies]
	dec a
	call SetSeenAndCaughtMon
	ld a, [wContestMon]
	and a
	jr z, .firstcatch
	call ClearTilemap
	call DisplayCaughtContestMonStats
	lb bc, 14, 12
	call PlaceYesNoBox
	ret c

.firstcatch
	call .generatestats
	ld a, [wTempEnemyMonSpecies]
	ld [wNamedObjectIndex], a
	call GetPokemonName
	ld hl, .ContestCaughtMonText
	call PrintText
	ret

.generatestats
	ld a, [wTempEnemyMonSpecies]
	ld [wCurSpecies], a
	ld [wCurPartySpecies], a
	call GetBaseData
	xor a
	ld bc, PARTYMON_STRUCT_LENGTH
	ld hl, wContestMon
	call ByteFill
	xor a
	ld [wMonType], a
	ld hl, wContestMon
	jp GeneratePartyMonStats

.ContestCaughtMonText:
	text_ram wStringBuffer1
	text "を　つかまえた！"
	prompt

DisplayCaughtContestMonStats:
	hlcoord 0, 4
	ld b, 5
	ld c, 8
	call Textbox

	hlcoord 10, 4
	ld b, 5
	ld c, 8
	call Textbox

	hlcoord 1, 3
	ld de, .Stock
	call PlaceString

	hlcoord 11, 3
	ld de, .This
	call PlaceString

	hlcoord 1, 8
	ld de, .Health
	call PlaceString

	hlcoord 11, 8
	ld de, .Health
	call PlaceString

	ld a, [wContestMon]
	ld [wNamedObjectIndex], a
	call GetPokemonName
	ld de, wStringBuffer1
	hlcoord 1, 6
	call PlaceString

	ld h, b
	ld l, c
	ld a, [wContestMonLevel]
	ld [wTempMonLevel], a
	call PrintLevel

	ld de, wEnemyMonNickname
	hlcoord 11, 6
	call PlaceString

	ld h, b
	ld l, c
	ld a, [wEnemyMonLevel]
	ld [wTempMonLevel], a
	call PrintLevel

	hlcoord 6, 8
	ld de, wContestMonMaxHP
	lb bc, 2, 3
	call PrintNum

	hlcoord 16, 8
	ld de, wEnemyMonMaxHP
	call PrintNum

	ld hl, ContestAskSwitchText
	call PrintText
	ret

.Health:
	db   "たいりょく"
	next "@"
.Stock:
	db "てもちの#@"
.This:
	db "こんどの#@"

ContestAskSwitchText:
	text "#を　いれかえる？"
	done
