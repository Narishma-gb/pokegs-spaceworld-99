; partial overdump of CmdQueue_StoneTable
Overdump_CmdQueue_StoneTable_partial:
	dw $36b6 ; HandleStoneQueue
	jr c, .fall_down_hole

.next
	ld hl, OBJECT_LENGTH
	add hl, de
	ld d, h
	ld e, l

	pop af
	dec a
	jr nz, @ - 50 ; .loop
	ret

.fall_down_hole
	pop af
	ret

Overdump_TalkToTrainerScript::
	faceplayer
	trainerflagaction CHECK_FLAG
	iftrue Overdump_AlreadyBeatenTrainerScript
	loadtemptrainer
	encountermusic
	sjump Overdump_StartBattleWithMapTrainerScript

Overdump_SeenByTrainerScript::
	loadtemptrainer
	encountermusic
	showemote EMOTE_SHOCK, LAST_TALKED, 30
	callasm TrainerWalkToPlayer
	applymovementlasttalked wMovementBuffer
	writeobjectxy LAST_TALKED
	faceobject PLAYER, LAST_TALKED
	sjump Overdump_StartBattleWithMapTrainerScript

Overdump_StartBattleWithMapTrainerScript:
	opentext
	trainertext TRAINERTEXT_SEEN
	waitbutton
	closetext
	loadtemptrainer
	startbattle
	reloadmapafterbattle
	trainerflagaction SET_FLAG
	loadmem wRunningTrainerBattleScript, -1

Overdump_AlreadyBeatenTrainerScript:
	scripttalkafter
