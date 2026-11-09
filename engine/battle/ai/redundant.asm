AI_Redundant:
; Check if move effect c will fail because it's already been used.
; Return z if the move is a good choice.
; Return nz if the move is a bad choice.
	ld a, c
	cp EFFECT_DREAM_EATER
	jr nz, .Heal
	ld a, [wBattleMonStatus]
	and a
	jp z, .Redundant
	jp .NotRedundant

.Heal
	cp EFFECT_HEAL
	jr nz, .LightScreen
	call AICheckEnemyMaxHP
	jp c, .Redundant
	jp .NotRedundant

.LightScreen
	cp EFFECT_LIGHT_SCREEN
	jr nz, .Mist
	ld a, [wEnemyScreens]
	bit SCREENS_REFLECT, a
	ret

.Mist:
	cp EFFECT_MIST
	jr nz, .FocusEnergy
	ld a, [wEnemySubStatus4]
	bit SUBSTATUS_MIST, a
	ret

.FocusEnergy:
	cp EFFECT_FOCUS_ENERGY
	jr nz, .Confuse
	ld a, [wEnemySubStatus4]
	bit SUBSTATUS_FOCUS_ENERGY, a
	ret

.Confuse:
	cp EFFECT_CONFUSE
	jr nz, .Transform
	ld a, [wPlayerSubStatus3]
	bit SUBSTATUS_CONFUSED, a
	ret

.Transform:
	cp EFFECT_TRANSFORM
	jr nz, .Reflect
	ld a, [wEnemySubStatus5]
	bit SUBSTATUS_TRANSFORMED, a
	ret

.Reflect:
	cp EFFECT_REFLECT
	jr nz, .Substitute
	ld a, [wEnemyScreens]
	bit SCREENS_REFLECT, a
	ret

.Substitute:
	cp EFFECT_SUBSTITUTE
	jr nz, .LeechSeed
	ld a, [wEnemySubStatus4]
	bit SUBSTATUS_SUBSTITUTE, a
	ret

.LeechSeed:
	cp EFFECT_LEECH_SEED
	jr nz, .Disable
	ld a, [wPlayerSubStatus4]
	bit SUBSTATUS_LEECH_SEED, a
	ret

.Disable:
	cp EFFECT_DISABLE
	jr nz, .Snore
	ld a, [wDisabledMove]
	and a
	ret

.Snore:
	cp EFFECT_SNORE
	jr nz, .SleepTalk
	ld a, [wEnemyMonStatus]
	and a
	jp z, .Redundant
	jp .NotRedundant

.SleepTalk:
	cp EFFECT_SLEEP_TALK
	jr nz, .MeanLook
	ld a, [wEnemyMonStatus]
	and a
	jp z, .Redundant
	jp .NotRedundant

.MeanLook:
	cp EFFECT_MEAN_LOOK
	jr nz, .Nightmare
	ld a, [wEnemySubStatus5]
	bit SUBSTATUS_CANT_RUN, a
	ret

.Nightmare:
	cp EFFECT_NIGHTMARE
	jr nz, .Spikes
	ld a, [wBattleMonStatus]
	and a
	jr z, .Redundant
	jr .NotRedundant

.Spikes:
	cp EFFECT_SPIKES
	jr nz, .Foresight
	ld a, [wPlayerScreens]
	bit SCREENS_SPIKES, a
	ret

.Foresight:
	cp EFFECT_FORESIGHT
	jr nz, .PerishSong
	ld a, [wPlayerSubStatus1]
	bit SUBSTATUS_IDENTIFIED, a
	ret

.PerishSong:
	cp EFFECT_PERISH_SONG
	jr nz, .Sandstorm
	ld a, [wPlayerSubStatus1]
	bit SUBSTATUS_PERISH, a
	ret

.Sandstorm:
	cp EFFECT_SANDSTORM
	jr nz, .Attract
	ld a, [wBattleWeather]
	cp WEATHER_SANDSTORM
	jr z, .Redundant
	jr .NotRedundant

.Attract:
	cp EFFECT_ATTRACT
	jr nz, .Safeguard
	ld a, [wPlayerSubStatus1]
	bit SUBSTATUS_IN_LOVE, a
	ret

.Safeguard:
	cp EFFECT_SAFEGUARD
	jr nz, .RainDance
	ld a, [wEnemyScreens]
	bit SCREENS_SAFEGUARD, a
	ret

.RainDance:
	cp EFFECT_RAIN_DANCE
	jr nz, .SunnyDay
	ld a, [wBattleWeather]
	cp WEATHER_RAIN
	jr z, .Redundant
	jr .NotRedundant

.SunnyDay:
	cp EFFECT_SUNNY_DAY
	jr nz, .SunnyDayUnused
	ld a, [wBattleWeather]
	cp WEATHER_RAIN
	jr z, .Redundant
	jr .NotRedundant

.SunnyDayUnused
	cp EFFECT_SUNNY_DAY
	jr nz, .Teleport
	ld a, [wBattleWeather]
	cp WEATHER_SUN
	jr z, .Redundant
	jr .NotRedundant

.Teleport
	cp EFFECT_TELEPORT
	jr z, .Redundant
	cp EFFECT_MORNING_SUN
	jr z, .CheckHP
	cp EFFECT_SYNTHESIS
	jr z, .CheckHP
	cp EFFECT_MOONLIGHT
	jr z, .CheckHP

.NotRedundant:
	xor a
	ret

.CheckHP:
	call AICheckEnemyMaxHP
	jr nc, .NotRedundant

.Redundant:
	ld a, 1
	and a
	ret
