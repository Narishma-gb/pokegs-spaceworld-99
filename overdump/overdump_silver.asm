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
	; fallthrough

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
; Restore the species of the second mon.
	ld hl, wPartySpecies + 1
	ld a, [wBugContestSecondPartySpecies]
	ld [hl], a
; Restore the party count, which must be recomputed.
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

SECTION "Bank 12 Overdump", ROMX[$7fac], BANK[18]

; partial duplicate of Gold's ElectabuzzFrontpic
INCBIN "gfx/pokemon/electabuzz/front_gold.2bpp.lz", 403


SECTION "Bank 15 Overdump", ROMX[$7fb8], BANK[21]

; partial duplicate of Gold's PikachuBackpic
INCBIN "gfx/pokemon/pikachu/back.2bpp.lz", 282


SECTION "Bank 17 Overdump", ROMX[$7ffe], BANK[23]

; partial duplicate of Gold's "Bank 17 Overdump"
INCBIN "gfx/pokemon/mew/back.2bpp.lz", 333


SECTION "Bank 1c Overdump", ROMX[$7fbc], BANK[28]

; partial duplicate of Gold's UnownZBackpic
INCBIN "gfx/pokemon/unown_z/back.2bpp.lz", 60

	db $ff


SECTION "Bank 1e Overdump", ROMX[$7fca], BANK[30]

; partial duplicate of Gold's UnownIBackpic
INCBIN "gfx/pokemon/unown_i/back.2bpp.lz", 46
