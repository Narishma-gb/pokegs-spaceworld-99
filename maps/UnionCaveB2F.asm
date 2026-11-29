	object_const_def
	const UNIONCAVEB2F_ROCKER
	const UNIONCAVEB2F_COOLTRAINER_F1
	const UNIONCAVEB2F_COOLTRAINER_F2
	const UNIONCAVEB2F_POKE_BALL1
	const UNIONCAVEB2F_POKE_BALL2
	const UNIONCAVEB2F_LAPRAS

UnionCaveB2F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, UnionCaveB2FLaprasCallback

UnionCaveB2FLaprasCallback:
	checkflag ENGINE_UNION_CAVE_LAPRAS
	iftrue .NoAppear
	readvar VAR_WEEKDAY
	ifequal FRIDAY, .Appear
.NoAppear:
	disappear UNIONCAVEB2F_LAPRAS
	endcallback

.Appear:
	appear UNIONCAVEB2F_LAPRAS
	endcallback

UnionCaveLapras:
	faceplayer
	cry LAPRAS
	loadwildmon LAPRAS, 20
	startbattle
	disappear UNIONCAVEB2F_LAPRAS
	setflag ENGINE_UNION_CAVE_LAPRAS
	reloadmapafterbattle
	end

TrainerCooltrainermNick:
	trainer COOLTRAINERM, NICK, EVENT_BEAT_COOLTRAINERM_NICK, CooltrainermNickSeenText, CooltrainermNickBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainermNickAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainerfGwen:
	trainer COOLTRAINERF, GWEN, EVENT_BEAT_COOLTRAINERF_GWEN, CooltrainerfGwenSeenText, CooltrainerfGwenBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainerfGwenAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainerfEmma:
	trainer COOLTRAINERF, EMMA, EVENT_BEAT_COOLTRAINERF_EMMA, CooltrainerfEmmaSeenText, CooltrainerfEmmaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainerfEmmaAfterBattleText
	waitbutton
	closetext
	end

UnionCaveB2FSilverPowder:
	itemball SILVERPOWDER

UnionCaveB2FSmokeBall:
	itemball SMOKE_BALL

UnionCaveB2FHiddenRevive:
	hiddenitem REVIVE, EVENT_UNION_CAVE_B2F_HIDDEN_REVIVE

CooltrainermNickSeenText:
	text "よのなかに<WA>２しゅるいの"
	line "にんげん<GA>いるんだ"
	cont "センス<NO>ある　やつと　ない　やつ"

	para "きみ<WA>どっちかな？"
	done

CooltrainermNickBeatenText:
	text "きらり　ひかっている！"
	done

CooltrainermNickAfterBattleText:
	text "きみ<NO>#<NO>センス"
	line "みどころ<GA>あった　ひかってた！"
	cont "きっと　つよく　なるよ！"
	done

CooltrainerfGwenSeenText:
	text "ただいま　ここで　とっくん　してるの"
	line "あなた　つきあって　くださらない？"
	done

CooltrainerfGwenBeatenText:
	text "ああん　もう！"
	line "つよすぎるわよ！"
	done

CooltrainerfGwenAfterBattleText:
	text "つよく　なるまで"
	line "ひとしれず　とっくん　するのよ！"
	done

CooltrainerfEmmaSeenText:
	text "すきな　#<GA>いるのなら"
	line "どんなところにだって　いくわ"
	cont "それ<GA><TRAINER>　なのよ！"
	done

CooltrainerfEmmaBeatenText:
	text "<WATASHI>　しょうぶ　するより"
	line "#　かわいがるほう<GA>すきかも"
	done

CooltrainerfEmmaAfterBattleText:
	text "まいしゅう　１どだけ"
	line "みずべに　#<GA>やってくるの"

	para "そ<NO>#に　あいたいなあ<⋯>"
	line "なんて　おもってるの"
	done

UnionCaveB2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  3, UNION_CAVE_B1F, 5

	def_coord_events

	def_bg_events
	bg_event  9,  3, BGEVENT_ITEM, UnionCaveB2FHiddenRevive

	def_object_events
	object_event 17, 16, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerCooltrainermNick, -1
	object_event  5, 13, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerCooltrainerfGwen, -1
	object_event  3, 28, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerCooltrainerfEmma, -1
	object_event 16,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, UnionCaveB2FSilverPowder, EVENT_UNION_CAVE_B2F_SILVERPOWDER
	object_event 12, 19, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, UnionCaveB2FSmokeBall, EVENT_UNION_CAVE_B2F_SMOKE_BALL
	object_event 11, 31, SPRITE_SURF, SPRITEMOVEDATA_SWIM_WANDER, 1, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, UnionCaveLapras, EVENT_UNION_CAVE_B2F_LAPRAS
