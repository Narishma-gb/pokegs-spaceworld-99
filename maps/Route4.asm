	object_const_def
	const ROUTE4_YOUNGSTER
	const ROUTE4_LASS1
	const ROUTE4_LASS2

Route4_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerBirdKeeperHank:
	trainer BIRD_KEEPER, HANK, EVENT_BEAT_BIRD_KEEPER_HANK, BirdKeeperHankSeenText, BirdKeeperHankBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperHankAfterBattleText
	waitbutton
	closetext
	end

TrainerPicnickerHope:
	trainer PICNICKER, HOPE, EVENT_BEAT_PICNICKER_HOPE, PicnickerHopeSeenText, PicnickerHopeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PicnickerHopeAfterBattleText
	waitbutton
	closetext
	end

TrainerPicnickerSharon:
	trainer PICNICKER, SHARON, EVENT_BEAT_PICNICKER_SHARON, PicnickerSharonSeenText, PicnickerSharonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PicnickerSharonAfterBattleText
	waitbutton
	closetext
	end

MtMoonSquareSign:
	jumptext MtMoonSquareSignText

Route4HiddenProtein:
	hiddenitem PROTEIN, EVENT_ROUTE_4_HIDDEN_PROTEIN

Route4HiddenIron:
	hiddenitem IRON, EVENT_ROUTE_4_HIDDEN_IRON

BirdKeeperHankSeenText:
	text "はつでんしょで"
	line "じけん<GA>あった　らしいな！"
	done

BirdKeeperHankBeatenText:
	text "ただ<NO>ヤジウマ　っす！"
	done

BirdKeeperHankAfterBattleText:
	text "はつでんしょに"
	line "いこうと　おもってるんだけど"
	cont "イワヤマ　トンネル<NO>ちかく"
	cont "だったっけ？"
	done

PicnickerHopeSeenText:
	text "なんとなく　かてそうな　かんじ！"
	line "あたしと　たいせん　しましょ！"
	done

PicnickerHopeBeatenText:
	text "つよいわ　やっぱ<⋯>！"
	done

PicnickerHopeAfterBattleText:
	text "おつきみやまに　ピッピが"
	line "すがたを　みせるって　きいたけど"
	cont "どこに　いるのかしら？"
	done

PicnickerSharonSeenText:
	text "あのう<⋯>"
	line "<WATASHI><⋯>"
	done

PicnickerSharonBeatenText:
	text "<⋯>　<⋯>　<⋯>"
	done

PicnickerSharonAfterBattleText:
	text "<⋯>　<⋯>　<⋯>"

	para "<⋯>　もう　すこし"
	line "しゅぎょう　してます<⋯>"
	done

MtMoonSquareSignText:
	text "おつきみやま　ひろば"
	line "<⋯>かいだんを　のぼって　すぐ！"
	done

Route4_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  5, MOUNT_MOON, 2

	def_coord_events

	def_bg_events
	bg_event  3,  7, BGEVENT_READ, MtMoonSquareSign
	bg_event 10,  3, BGEVENT_ITEM, Route4HiddenProtein
	bg_event 37,  4, BGEVENT_ITEM, Route4HiddenIron

	def_object_events
	object_event 17,  9, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 2, 2, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBirdKeeperHank, -1
	object_event  7,  7, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerPicnickerHope, -1
	object_event 34, 15, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerPicnickerSharon, -1
