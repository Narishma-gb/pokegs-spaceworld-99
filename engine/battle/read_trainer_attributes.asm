GetTrainerClassName:
	ld hl, wRivalName
	ld a, c
	cp RIVAL1
	jr z, .rival
	cp CAL
	jr nz, .trainer

	ld a, BANK(sMysteryGiftTrainerHouseFlag)
	call OpenSRAM
	ld hl, sMysteryGiftPartnerName
	ld a, [sMysteryGiftTrainerHouseFlag]
	and a
	jr nz, .trainer_house

	call CloseSRAM
	ld a, CAL
	jr .trainer

.trainer_house
	call .rival
	jp CloseSRAM

.trainer
	ld [wCurSpecies], a
	ld a, TRAINER_NAME
	ld [wNamedObjectType], a
	call GetName
	ld de, wStringBuffer1
	ret

.rival
	ld de, wStringBuffer1
	push de
	ld bc, TRAINER_CLASS_NAME_LENGTH
	call CopyBytes
	pop de
	ret

GetOTName:
	ld hl, wOTPlayerName
	ld a, [wLinkMode]
	and a
	jr nz, .ok

	ld hl, wRivalName
	ld a, c
	cp RIVAL1
	jr z, .ok
	cp CAL
	jr nz, .trainer

	ld a, BANK(sMysteryGiftTrainerHouseFlag)
	call OpenSRAM
	ld hl, sMysteryGiftPartnerName
	ld a, [sMysteryGiftTrainerHouseFlag]
	and a
	jr nz, .trainer_house

	call CloseSRAM
	ld a, CAL
	jr .trainer

.trainer_house
	call .ok
	jp CloseSRAM

.trainer
	ld [wCurSpecies], a
	ld a, TRAINER_NAME
	ld [wNamedObjectType], a
	call GetName
	ld hl, wStringBuffer1

.ok
	ld bc, TRAINER_CLASS_NAME_LENGTH
	ld de, wOTClassName
	push de
	call CopyBytes
	pop de
	ret

GetTrainerAttributes::
	ld a, [wTrainerClass]
	ld c, a
	call GetOTName
	ld a, [wTrainerClass]
	dec a
	ld hl, TrainerClassAttributes + TRNATTR_ITEM1
	ld bc, NUM_TRAINER_ATTRIBUTES
	call AddNTimes
	ld de, wEnemyTrainerItem1
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	ld a, [hl]
	ld [wEnemyTrainerBaseReward], a
	ret

INCLUDE "data/trainers/attributes.asm"
