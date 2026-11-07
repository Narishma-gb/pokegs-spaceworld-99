BattleCommand_Selfdestruct:
	ld a, ANIM_PLAYER_DAMAGE - BATTLE_AFTERANIMS
	ld [wBattleAfterAnim], a
	ld c, 3
	call DelayFrames
	ld a, $1
	ld [wBattleAnimParam], a
	call BattleCommand_LowerSub
	call LoadMoveAnim
	ld a, BATTLE_VARS_STATUS
	call GetBattleVarAddr
	xor a
	ld [hli], a
	inc hl
	ld [hli], a
	ld [hl], a
	ld a, BATTLE_VARS_SUBSTATUS4
	call GetBattleVarAddr
	res SUBSTATUS_LEECH_SEED, [hl]
	jp RefreshBattleHuds
