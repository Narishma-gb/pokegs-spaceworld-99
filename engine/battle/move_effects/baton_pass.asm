BattleCommand_BatonPass::
	ldh a, [hBattleTurn]
	and a
	jp nz, .Enemy

; Need something to switch to
	ld de, wPartySpecies
	ld hl, wPartyMon1HP
	ld bc, 0
.party_loop
	ld a, [de]
	inc de
	cp -1
	jr z, .party_done

	ld a, [wCurBattleMon]
	cp c
	jr z, .next

	ld a, [hli]
	or b
	ld b, a
	ld a, [hld]
	or b
	ld b, a

.next
	push bc
	ld bc, PARTYMON_STRUCT_LENGTH
	add hl, bc
	pop bc
	inc c
	jr .party_loop

.party_done
	ld a, b
	and a
	jp z, FailedBatonPass

	call UpdateBattleMonInParty
	call AnimateCurrentMove

	ld c, 50
	call DelayFrames

; Transition into switchmon menu
	call LoadStandardMenuHeader
	call ClearBGPalettes
	farcall LoadPartyMenuGFX
	farcall InitPartyMenuWithCancel
	farcall InitPartyMenuGFX

	ld a, $2
	ld [wPartyMenuActionText], a
.menu_loop
	farcall WritePartyMenuTilemap
	farcall PlacePartyMenuText

	call WaitBGMap
	call SetDefaultBGPAndOBP
	call DelayFrame
	farcall PartyMenuSelect
	jr nc, .mon_selected

	ld de, SFX_WRONG
	call PlaySFX
	call WaitSFX
	jr .menu_loop

.mon_selected
	ld hl, wCurBattleMon
	ld a, [wCurPartyMon]
	cp [hl]
	jr nz, .ok
	ld hl, BattleText_MonIsAlreadyOut
	call StdBattleTextbox
	jr .menu_loop

.ok
	ld hl, CheckIfCurPartyMonIsFitToFight
	call CallBattleCore
	jr z, .menu_loop

; Return to battle scene
	call ClearPalettes
	callfar _LoadBattleFontsHPBar
	call CloseWindow
	call ClearSprites
	hlcoord 1, 0
	lb bc, 4, 10
	call ClearBox
	ld b, SCGB_BATTLE_COLORS
	call GetSGBLayout
	call SetDefaultBGPAndOBP
	call ResetActorDisable
	call BatonPass_LinkPlayerSwitch

	ld hl, PassedBattleMonEntrance
	call CallBattleCore

	xor a
	ld [wPlayerWrapCount], a
	ld [wEnemyWrapCount], a
	ret

.Enemy:
; Wildmons don't have anything to switch to
	ld a, [wBattleMode]
	dec a ; WILDMON
	jp z, FailedBatonPass

	ld de, wOTPartySpecies
	ld hl, wOTPartyMon1HP
	ld bc, 0
.enemy_party_loop
	ld a, [de]
	inc de
	cp -1
	jr z, .enemy_party_done

	ld a, [wCurOTMon]
	cp c
	jr z, .next2

	ld a, [hli]
	or b
	ld b, a
	ld a, [hld]
	or b
	ld b, a

.next2
	push bc
	ld bc, PARTYMON_STRUCT_LENGTH
	add hl, bc
	pop bc
	inc c
	jr .enemy_party_loop

.enemy_party_done
	ld a, b
	and a
	jr z, FailedBatonPass

	call UpdateEnemyMonInParty
	call AnimateCurrentMove
	call ResetActorDisable
	call BatonPass_LinkEnemySwitch

; Passed enemy PartyMon entrance
	xor a
	ld [wEnemySwitchMonIndex], a
	ld hl, EnemySwitch_SetMode
	call CallBattleCore

	xor a
	ld [wPlayerWrapCount], a
	ld [wEnemyWrapCount], a

	ld a, TRUE
	ld [wApplyStatLevelMultipliersToEnemy], a
	ld hl, ApplyStatLevelMultiplierOnAllStats
	call CallBattleCore

	ld hl, SpikesDamage
	call CallBattleCore
	ret

BatonPass_LinkPlayerSwitch:
	ld a, [wLinkMode]
	and a
	ret z

	ld a, BATTLEPLAYERACTION_USEITEM
	ld [wBattlePlayerAction], a

	call LoadStandardMenuHeader
	ld hl, LinkBattleSendReceiveAction
	call CallBattleCore
	call CloseWindow

	xor a ; BATTLEPLAYERACTION_USEMOVE
	ld [wBattlePlayerAction], a
	ret

BatonPass_LinkEnemySwitch:
	ld a, [wLinkMode]
	and a
	ret z

	call LoadStandardMenuHeader
	ld hl, LinkBattleSendReceiveAction
	call CallBattleCore
	jp CloseWindow

FailedBatonPass:
	call AnimateFailedMove
	jp PrintButItFailed
