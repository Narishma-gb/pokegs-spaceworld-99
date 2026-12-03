	object_const_def
	const FASTSHIPCABINS_NNW_NNE_NE_COOLTRAINER_M
	const FASTSHIPCABINS_NNW_NNE_NE_COOLTRAINER_F
	const FASTSHIPCABINS_NNW_NNE_NE_SUPER_NERD
	const FASTSHIPCABINS_NNW_NNE_NE_POKEFAN_M
	const FASTSHIPCABINS_NNW_NNE_NE_SAILOR
	const FASTSHIPCABINS_NNW_NNE_NE_GENTLEMAN
	const FASTSHIPCABINS_NNW_NNE_NE_PHARMACIST

FastShipCabins_NNW_NNE_NE_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerCooltrainermSean:
	trainer COOLTRAINERM, SEAN, EVENT_BEAT_COOLTRAINERM_SEAN, CooltrainermSeanSeenText, CooltrainermSeanBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainermSeanAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainerfCarol:
	trainer COOLTRAINERF, CAROL, EVENT_BEAT_COOLTRAINERF_CAROL, CooltrainerfCarolSeenText, CooltrainerfCarolBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainerfCarolAfterBattleText
	waitbutton
	closetext
	end

TrainerPokemaniacEthan:
	trainer POKEMANIAC, ETHAN, EVENT_BEAT_POKEMANIAC_ETHAN, PokemaniacEthanSeenText, PokemaniacEthanBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokemaniacEthanAfterBattleText
	waitbutton
	closetext
	end

TrainerHikerNoland:
	trainer HIKER, NOLAND, EVENT_BEAT_HIKER_NOLAND, HikerNolandSeenText, HikerNolandBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerNolandAfterBattleText
	waitbutton
	closetext
	end

TrainerGentlemanEdward:
	trainer GENTLEMAN, EDWARD, EVENT_BEAT_GENTLEMAN_EDWARD, GentlemanEdwardSeenText, GentlemanEdwardBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GentlemanEdwardAfterBattleText
	waitbutton
	closetext
	end

TrainerBurglarCorey:
	trainer BURGLAR, COREY, EVENT_BEAT_BURGLAR_COREY, BurglarCoreySeenText, BurglarCoreyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BurglarCoreyAfterBattleText
	waitbutton
	closetext
	end

TrainerSailorStanly:
	trainer SAILOR, STANLY, EVENT_BEAT_SAILOR_STANLY, SailorStanlySeenText, SailorStanlyBeatenText, 0, .Script

.Script:
	opentext
	writetext SailorStanlyAfterBattleText
	waitbutton
	closetext
	setevent EVENT_FAST_SHIP_LAZY_SAILOR
	setmapscene FAST_SHIP_B1F, SCENE_FASTSHIPB1F_NOOP
	readvar VAR_FACING
	ifequal RIGHT, .Movement2
	applymovement FASTSHIPCABINS_NNW_NNE_NE_SAILOR, FastShipLazySailorLeavesMovement1
	playsound SFX_EXIT_BUILDING
	disappear FASTSHIPCABINS_NNW_NNE_NE_SAILOR
	waitsfx
	end

.Movement2:
	applymovement FASTSHIPCABINS_NNW_NNE_NE_SAILOR, FastShipLazySailorLeavesMovement2
	playsound SFX_EXIT_BUILDING
	disappear FASTSHIPCABINS_NNW_NNE_NE_SAILOR
	waitsfx
	end

FastShipCabins_NNW_NNE_NETrashcan:
	jumpstd TrashCanScript

FastShipLazySailorLeavesMovement1:
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

FastShipLazySailorLeavesMovement2:
	step DOWN
	step LEFT
	step LEFT
	step UP
	step UP
	step UP
	step_end

CooltrainermSeanSeenText:
	text "カントーへ　いって"
	line "うでだめし　を　するんだよ！"
	done

CooltrainermSeanBeatenText:
	text "かちたかった<⋯>！"
	done

CooltrainermSeanAfterBattleText:
	text "ジョウト<NO><TRAINER>でも"
	line "カントー<NO>ジムリーダーと"
	cont "たたかうこと<GA>できるのさ！"
	done

CooltrainerfCarolSeenText:
	text "あたしも　チャンピオンを"
	line "めざして　がんばってるの！"
	done

CooltrainerfCarolBeatenText:
	text "あたしと　あなた"
	line "なに<GA>ちがうの<⋯>！？"
	done

CooltrainerfCarolAfterBattleText:
	text "いつか　きっと"
	line "あなたに　かって　みせるわ！"
	done

PokemaniacEthanSeenText:
	text "カントー<NO>にんき　ディージェイ"
	line "リリスちゃんを　しってる？"
	done

PokemaniacEthanBeatenText:
	text "うぎゃーっ！"
	done

PokemaniacEthanAfterBattleText:
	text "リリスちゃんも　いいけど"
	line "クルミちゃん　サイコー！"
	cont "ジョウトのラジオを　ききたい！"
	done

HikerNolandSeenText:
	text "キミ<WA>ひとりか！？"
	line "じゃあ　#しょうぶだ！"
	done

HikerNolandBeatenText:
	text "つよすぎーっ！"
	done

HikerNolandAfterBattleText:
	text "<WATASHI>を　まんぞく　させるような"
	line "けわしい　やまが"
	cont "カントーにも　あるんだろうか？"
	done

SailorStanlySeenText:
	text "いかにも　オレ<WA>ふなのりだ！"
	line "しかし　サボっていた　わけじゃない！"
	cont "だれも　いない　へやだったから"
	cont "ちょっと　ひるね　してただけだ<⋯>！"

	para "ええい！"
	line "#　しょうぶだ！"
	done

SailorStanlyBeatenText:
	text "ごめんなさい"
	line "オレ<GA>まちがってましたー！"
	done

SailorStanlyAfterBattleText:
	text "ふなのり<WA>ちからしごと"
	line "ほんとに　つかれるんだよ<⋯>"

	para "って　こどもに　いいわけしても"
	line "しかた　ないか<⋯>"
	done

GentlemanEdwardSeenText:
	text "うーむ　こまった"
	line "だいじなものを　なくして　しまった"
	done

GentlemanEdwardBeatenText:
	text "み<⋯>"
	line "みつからない<⋯>！"
	done

GentlemanEdwardAfterBattleText:
	text "しょうがない　あきらめるか"
	line "あー　キミ　キミ！"
	cont "さがさなくて　いいからね"
	cont "わすれて　くれたまえ！"
	done

BurglarCoreySeenText:
	text "いえーいっ！"
	line "ラッキー！"
	done

BurglarCoreyBeatenText:
	text "まけたのは"
	line "アンラッキー！"
	done

BurglarCoreyAfterBattleText:
	text "キレイな　コインを"
	line "へやで　ひろっちゃったよ"

	para "まえに　このへやを　つかってた"
	line "きゃく<GA>おとしたのかな<⋯>？"
	done

FastShipCabins_NNW_NNE_NE_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  0, FAST_SHIP_1F, 2
	warp_event  2, 12, FAST_SHIP_1F, 3
	warp_event  2, 24, FAST_SHIP_1F, 4

	def_coord_events

	def_bg_events
	bg_event  6, 13, BGEVENT_READ, FastShipCabins_NNW_NNE_NETrashcan
	bg_event  7, 19, BGEVENT_READ, FastShipCabins_NNW_NNE_NETrashcan
	bg_event  7, 31, BGEVENT_READ, FastShipCabins_NNW_NNE_NETrashcan

	def_object_events
	object_event  4,  3, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerCooltrainermSean, EVENT_FAST_SHIP_PASSENGERS_EASTBOUND
	object_event  1,  5, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerCooltrainerfCarol, EVENT_FAST_SHIP_PASSENGERS_EASTBOUND
	object_event  1,  5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerPokemaniacEthan, EVENT_FAST_SHIP_PASSENGERS_WESTBOUND
	object_event  4, 17, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerHikerNoland, EVENT_FAST_SHIP_PASSENGERS_FIRST_TRIP
	object_event  4, 26, SPRITE_SAILOR, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 0, TrainerSailorStanly, EVENT_FAST_SHIP_CABINS_NNW_NNE_NE_SAILOR
	object_event  7, 30, SPRITE_GENTLEMAN, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerGentlemanEdward, EVENT_FAST_SHIP_PASSENGERS_EASTBOUND
	object_event  2, 30, SPRITE_PHARMACIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 4, TrainerBurglarCorey, EVENT_FAST_SHIP_PASSENGERS_WESTBOUND
