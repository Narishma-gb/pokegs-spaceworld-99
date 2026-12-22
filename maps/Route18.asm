	object_const_def
	const ROUTE18_YOUNGSTER1
	const ROUTE18_YOUNGSTER2

Route18_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerBirdKeeperBoris:
	trainer BIRD_KEEPER, BORIS, EVENT_BEAT_BIRD_KEEPER_BORIS, BirdKeeperBorisSeenText, BirdKeeperBorisBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperBorisAfterBattleText
	waitbutton
	closetext
	end

TrainerBirdKeeperJose1:
; bug: this is likely an oversight, as JOSE is already met on Route 27, and BOB is the opponent here in final G/S
	trainer BIRD_KEEPER, JOSE1, EVENT_BEAT_BIRD_KEEPER_JOSE, BirdKeeperJose1SeenText, BirdKeeperJose1BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperJose1AfterBattleText
	waitbutton
	closetext
	end

Route18Sign:
	jumptext Route18SignText

BirdKeeperBorisSeenText:
	text "#　さがし<NO>コツは"
	line "くさむら　みつけたら"
	cont "まず　はいってみる　ことだね！"
	done

BirdKeeperBorisBeatenText:
	text "ひー！"
	done

BirdKeeperBorisAfterBattleText:
	text "きみ　ぐらい　つよければ"
	line "たいせん　するのも　たのしいでしょ"
	done

BirdKeeperJose1SeenText:
	text "サイクリング　ロードが"
	line "タマムシへ<NO>ちかみち　だよね！"
	done

BirdKeeperJose1BeatenText:
	text "<⋯>　<⋯>ふう！"
	done

BirdKeeperJose1AfterBattleText:
	text "じてんしゃ　もってないから"
	line "ちかみち　つかえないんだけどね"
	done

Route18SignText:
	text "<KOKO_WA>１８<ROUTE>"
	line "タマムシ　<⋯>　セキチク"
	done

Route18_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  6, ROUTE_17_ROUTE_18_GATE, 3
	warp_event  2,  7, ROUTE_17_ROUTE_18_GATE, 4

	def_coord_events

	def_bg_events
	bg_event  9,  5, BGEVENT_READ, Route18Sign

	def_object_events
	object_event  9, 12, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBirdKeeperBoris, -1
	object_event  6,  6, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerBirdKeeperJose1, -1
