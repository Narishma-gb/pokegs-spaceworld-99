	object_const_def
	const ROUTE2_BUG_CATCHER1
	const ROUTE2_BUG_CATCHER2
	const ROUTE2_BUG_CATCHER3
	const ROUTE2_POKE_BALL1
	const ROUTE2_POKE_BALL2
	const ROUTE2_POKE_BALL3
	const ROUTE2_POKE_BALL4

Route2_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerBugCatcherRob:
	trainer BUG_CATCHER, ROB, EVENT_BEAT_BUG_CATCHER_ROB, BugCatcherRobSeenText, BugCatcherRobBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BugCatcherRobAfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherEd:
	trainer BUG_CATCHER, ED, EVENT_BEAT_BUG_CATCHER_ED, BugCatcherEdSeenText, BugCatcherEdBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BugCatcherEdAfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherDoug:
	trainer BUG_CATCHER, DOUG, EVENT_BEAT_BUG_CATCHER_DOUG, BugCatcherDougSeenText, BugCatcherDougBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BugCatcherDougAfterBattleText
	waitbutton
	closetext
	end

Route2Sign:
	jumptext Route2SignText

Route2DiglettsCaveSign:
	jumptext Route2DiglettsCaveSignText

Route2HPUp:
	itemball HP_UP

Route2Protein:
	itemball PROTEIN

Route2Carbos:
	itemball CARBOS

Route2Calcium:
	itemball CALCIUM

Route2HiddenXAttack:
	hiddenitem X_ATTACK, EVENT_ROUTE_2_HIDDEN_X_ATTACK

Route2HiddenXDefend:
	hiddenitem X_DEFEND, EVENT_ROUTE_2_HIDDEN_X_DEFEND

Route2HiddenFullRestore:
	hiddenitem FULL_RESTORE, EVENT_ROUTE_2_HIDDEN_FULL_RESTORE

Route2HiddenXSpeed:
	hiddenitem X_SPEED, EVENT_ROUTE_2_HIDDEN_X_SPEED

BugCatcherRobSeenText:
	text "ボク<NO>むし#　つよいぜ！"
	line "かくごしろ！"
	done

BugCatcherRobBeatenText:
	text "やられたー！"
	done

BugCatcherRobAfterBattleText:
	text "もっと　つよい　むし#"
	line "さがそー　っと！"
	done

BugCatcherEdSeenText:
	text "はんズボンで　くさむらに　はいると"
	line "くさで　あしを　きったり　しない？"
	done

BugCatcherEdBeatenText:
	text "いたたたたた<⋯>！"
	done

BugCatcherEdAfterBattleText:
	text "おフロに　はいると"
	line "しみるんだよね　すごく！"
	done

BugCatcherDougSeenText:
	text "おんなのこ　って"
	line "どうして　けむし　きらい　かなあ？"
	done

BugCatcherDougBeatenText:
	text "だめだ！"
	done

BugCatcherDougAfterBattleText:
	text "けむしを　ゆびで　つまんだ　ときの"
	line "ぷにぷに　した　かんしょく！"
	cont "アレ<GA>いいのにっ！"
	done

Route2SignText:
	text "<KOKO_WA>２ばんどうろ"
	line "トキワシティ　<⋯>　ニビシティ"
	done

Route2DiglettsCaveSignText:
	text "<KOKO_WA>ディグダ<NO>あな"
	done

Route2_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 15, 15, ROUTE_2_NUGGET_HOUSE, 1
	warp_event 15, 31, ROUTE_2_GATE, 3
	warp_event 16, 27, ROUTE_2_GATE, 1
	warp_event 17, 27, ROUTE_2_GATE, 2
	warp_event 12,  7, DIGLETTS_CAVE, 3

	def_coord_events

	def_bg_events
	bg_event  7, 51, BGEVENT_READ, Route2Sign
	bg_event 11,  9, BGEVENT_READ, Route2DiglettsCaveSign
	bg_event  6, 23, BGEVENT_ITEM, Route2HiddenXAttack
	bg_event  4, 14, BGEVENT_ITEM, Route2HiddenXDefend
	bg_event  0, 26, BGEVENT_ITEM, Route2HiddenFullRestore
	bg_event 11, 29, BGEVENT_ITEM, Route2HiddenXSpeed

	def_object_events
	object_event  8, 35, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerBugCatcherRob, -1
	object_event  5,  4, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_SPINRANDOM_FAST, 1, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerBugCatcherEd, -1
	object_event  4, 43, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_SPINRANDOM_FAST, 1, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerBugCatcherDoug, -1
	object_event  0, 29, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route2HPUp, EVENT_ROUTE_2_HP_UP
	object_event  2, 23, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route2Protein, EVENT_ROUTE_2_PROTEIN
	object_event 11, 13, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route2Carbos, EVENT_ROUTE_2_CARBOS
	object_event 14, 50, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route2Calcium, EVENT_ROUTE_2_CALCIUM
