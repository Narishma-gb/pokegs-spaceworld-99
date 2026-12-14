	object_const_def
	const MOUNTMOON_RIVAL

MountMoon_MapScripts:
	def_scene_scripts
	scene_script MountMoonRivalEncounterScene, SCENE_MOUNTMOON_RIVAL_BATTLE
	scene_script MountMoonNoopScene,           SCENE_MOUNTMOON_NOOP

	def_callbacks

MountMoonRivalEncounterScene:
	sdefer MountMoonRivalBattleScript
	end

MountMoonNoopScene:
	end

MountMoonRivalBattleScript:
	turnobject PLAYER, RIGHT
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	applymovement MOUNTMOON_RIVAL, MountMoonRivalMovementBefore
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext MountMoonRivalTextBefore
	waitbutton
	closetext
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .Totodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .Chikorita
	winlosstext MountMoonRivalTextWin, MountMoonRivalTextLoss
	setlasttalked MOUNTMOON_RIVAL
	loadtrainer RIVAL1, RIVAL1_6_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .FinishBattle

.Totodile:
	winlosstext MountMoonRivalTextWin, MountMoonRivalTextLoss
	setlasttalked MOUNTMOON_RIVAL
	loadtrainer RIVAL1, RIVAL1_6_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .FinishBattle

.Chikorita:
	winlosstext MountMoonRivalTextWin, MountMoonRivalTextLoss
	setlasttalked MOUNTMOON_RIVAL
	loadtrainer RIVAL1, RIVAL1_6_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .FinishBattle

.FinishBattle:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext MountMoonRivalTextAfter
	waitbutton
	closetext
	turnobject PLAYER, UP
	turnobject PLAYER, RIGHT
	applymovement MOUNTMOON_RIVAL, MountMoonRivalMovementAfter
	disappear MOUNTMOON_RIVAL
	setscene SCENE_MOUNTMOON_NOOP
	playmapmusic
	end

MountMoonRivalMovementBefore:
	step LEFT
	step LEFT
	step LEFT
	step_end

MountMoonRivalMovementAfter:
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

MountMoonRivalTextBefore:
	text "<⋯>　<⋯>　<⋯>"

	para "ひさしぶりだな　<PLAYER>"

	para "<⋯>　オレ<WA>おまえに　まけてから"
	line "じぶんに　なに<GA>たりないのか"
	cont "こいつらと　いっしょに"
	cont "ずっと　かんがえてた<⋯>"

	para "そして　みつけだした　こたえ"
	line "<PLAYER>！"
	cont "おまえに　みせてやるよ"
	done

MountMoonRivalTextWin:
	text "<⋯>　<⋯>　<⋯>"

	para "こいつら<NO>もてる　ちから"
	line "さいだいげんに　だせるよう"
	cont "そだてた　つもり　なのに<⋯>"

	para "<⋯>　まだ　たりないのか"
	done

MountMoonRivalTextAfter:
	text "<⋯>　<⋯>　<⋯>"

	para "<⋯>　たしかに　オレ<NO>まけだ"

	para "それ<WA>みとめるよ"
	line "だけど　これで　おわり　じゃない"

	para "いつか　さいきょうの"
	line "#<TRAINER>に　なってみせる"

	para "<⋯>　こいつらも"
	line "オレに　ついてきて　くれるからな"

	para "<⋯>　いいか　<PLAYER>"
	line "いつか　おまえを　たおして"
	cont "オレ<NO>つよさ　おしえてやるからな"
	done

MountMoonRivalTextLoss:
	text "<⋯>　<⋯>　<⋯>"

	para "これで　かり<WA>かえした"

	para "<⋯>　あと<WA>こいつらと　いっしょに"
	line "チャンピオンを　たおして"
	cont "せかい　さいきょうの"
	cont "#<TRAINER>に　なるぜ"
	done

MountMoon_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  3, ROUTE_3, 1
	warp_event 15, 15, ROUTE_4, 1
	warp_event 13,  3, MOUNT_MOON, 7
	warp_event 15, 11, MOUNT_MOON, 8
	warp_event 25,  5, MOUNT_MOON_SQUARE, 1
	warp_event 25, 15, MOUNT_MOON_SQUARE, 2
	warp_event 25,  3, MOUNT_MOON, 3
	warp_event 25, 13, MOUNT_MOON, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  7,  3, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_MT_MOON_RIVAL
