	object_const_def
	const MAHOGANYGYM_PRYCE
	const MAHOGANYGYM_BEAUTY1
	const MAHOGANYGYM_ROCKER1
	const MAHOGANYGYM_BEAUTY2
	const MAHOGANYGYM_ROCKER2
	const MAHOGANYGYM_ROCKER3
	const MAHOGANYGYM_GYM_GUIDE

MahoganyGym_MapScripts:
	def_scene_scripts

	def_callbacks

MahoganyGymPryceScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_PRYCE
	iftrue .FightDone
	writetext PryceText_Intro
	waitbutton
	closetext
	winlosstext PryceText_Impressed, 0
	loadtrainer PRYCE, PRYCE1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_PRYCE
	opentext
	writetext Text_ReceivedGlacierBadge
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_GLACIERBADGE
	readvar VAR_BADGES
	scall MahoganyGymActivateRockets
.FightDone:
	checkevent EVENT_GOT_TM16_ICY_WIND
	iftrue PryceScript_Defeat
	setevent EVENT_BEAT_SWIMMERF_LISA
	setevent EVENT_BEAT_SWIMMERF_JILL
	setevent EVENT_BEAT_SWIMMERF_MARY
	setevent EVENT_BEAT_SWIMMERM_HAL
	setevent EVENT_BEAT_SWIMMERM_PATON
	setevent EVENT_BEAT_SWIMMERM_DARYL
	setevent EVENT_BEAT_SWIMMERM_WALTER
	writetext PryceText_GlacierBadgeSpeech
	promptbutton
	verbosegiveitem TM_ICY_WIND
	iffalse MahoganyGym_NoRoomForIcyWind
	setevent EVENT_GOT_TM16_ICY_WIND
	writetext PryceText_IcyWindSpeech
	waitbutton
	closetext
	end

PryceScript_Defeat:
	writetext PryceText_CherishYourPokemon
	waitbutton
MahoganyGym_NoRoomForIcyWind:
	closetext
	end

MahoganyGymActivateRockets:
	ifequal 7, .RadioTowerRockets
	ifequal 6, .GoldenrodRockets
	end

.GoldenrodRockets:
	jumpstd GoldenrodRocketsScript

.RadioTowerRockets:
	jumpstd RadioTowerRocketsScript

TrainerSwimmerfLisa:
	trainer SWIMMERF, LISA, EVENT_BEAT_SWIMMERF_LISA, SwimmerfLisaSeenText, SwimmerfLisaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfLisaAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmerfJill:
	trainer SWIMMERF, JILL, EVENT_BEAT_SWIMMERF_JILL, SwimmerfJillSeenText, SwimmerfJillBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfJillAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermHal:
	trainer SWIMMERM, HAL, EVENT_BEAT_SWIMMERM_HAL, SwimmermHalSeenText, SwimmermHalBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermHalAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermPaton:
	trainer SWIMMERM, PATON, EVENT_BEAT_SWIMMERM_PATON, SwimmermPatonSeenText, SwimmermPatonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermPatonAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermDaryl:
	trainer SWIMMERM, DARYL, EVENT_BEAT_SWIMMERM_DARYL, SwimmermDarylSeenText, SwimmermDarylBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermDarylAfterBattleText
	waitbutton
	closetext
	end

MahoganyGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_PRYCE
	iftrue .MahoganyGymGuideWinScript
	writetext MahoganyGymGuideText
	waitbutton
	closetext
	end

.MahoganyGymGuideWinScript:
	writetext MahoganyGymGuideWinText
	waitbutton
	closetext
	end

MahoganyGymStatue:
	checkflag ENGINE_GLACIERBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, PRYCE, PRYCE1
	jumpstd GymStatue2Script

PryceText_Intro:
	text "#も　ひとも"
	line "いきていると　いろいろ　ある"

	para "<WATASHI>も　いろいろ"
	line "つらいことを　あじわった"

	para "じんせい<NO>せんぱい　として"
	line "それを　おしえて　やろう"

	para "きみ<GA>うまれるまえから"
	line "#と　いっしょに　いる"
	cont "おいそれと　まけたり<WA>せん"

	para "ふゆ<NO>ヤナギと　よばれる"
	line "そ<NO>じつりょく　みせてやろうかの"
	done

PryceText_Impressed:
	text "うんうん"
	line "みごとな　たたかいっぷり"

	para "そ<NO>つよい　きもち<GA>あれば"
	line "なに<GA>あっても"
	cont "のりこえて　いけるだろうよ"

	para "うむ！"
	line "こ<NO>バッジを　もっていきなさい"
	done

Text_ReceivedGlacierBadge:
	text "<PLAYER><WA>ヤナギから"
	line "アイスバッジを　もらった！"
	done

PryceText_GlacierBadgeSpeech:
	text "それを　もっておると"
	line "とくしゅ　こうげきに　つよくなる"

	para "それから"
	line "あれくるう　うず<NO>うえを　すすめる"
	cont "うずしお　なる　わざも　つかえる"

	para "それから　こいつは"
	line "わしから<NO>せんべつ　だよ"
	done

PryceText_IcyWindSpeech:
	text "そいつ<WA>こごえるかぜ"

	para "ダメージを　あたえつつ"
	line "すばやさを　さげる<⋯>"

	para "まさに　ふゆ<NO>きびしさを"
	line "かんじさせる　わざ　よ"
	done

PryceText_CherishYourPokemon:
	text "こおりと　ゆき<GA>とければ<⋯>"
	line "はるに　なる"

	para "きみ<WA>これから　ながいじかん"
	line "#と　いっしょに　いられる"
	cont "それを　たいせつ　にな"
	done

SwimmermHalSeenText:
	text "おれ<WA>ヤナギさん<NO>つよさ"
	line "そ<NO>ひみつを　しっているぜ！"
	done

SwimmermHalBeatenText:
	text "しょうがない"
	line "ひみつを　おしえて　やろう"
	done

SwimmermHalAfterBattleText:
	text "ヤナギさん<GA>つよい　りゆう<⋯>"

	para "それ<WA>まいにち"
	line "つめたい　たきに　うたれて"
	cont "みも　こころも　きたえてるからだ！"
	done

SwimmermPatonSeenText:
	text "さっきまで　およいでたから"
	line "からだ　ひえきってるんだ<⋯>"
	done

SwimmermPatonBeatenText:
	text "さ　さむい<⋯>"
	done

SwimmermPatonAfterBattleText:
	text "みてよ<⋯>"
	line "くちびる　むらさきいろ　でしょ"
	done

SwimmermDarylSeenText:
	text "こおらされると　#"
	line "なにも　できなくなるぞー！"
	done

SwimmermDarylBeatenText:
	text "なにも　できなかったの<WA>こっちか"
	done

SwimmermDarylAfterBattleText:
	text "そういえば<⋯>　こおらされても"
	line "つかえる　わざも　あるらしいなあ"
	done

SwimmerfLisaSeenText:
	text "おねえさん<GA>しょうぶ<NO>きびしさ"
	line "おしえて　あげるわよ！"
	done

SwimmerfLisaBeatenText:
	text "あらら　つよいんだ！"
	done

SwimmerfLisaAfterBattleText:
	text "しょうぶ<NO>きびしさ　わかってるのね"
	line "だったら　いうこと<WA>なにもないわ"
	done

SwimmerfJillSeenText:
	text "あたし<NO>ジュゴンちゃん"
	line "さむい<NO>だいすき　なのよ！"
	done

SwimmerfJillBeatenText:
	text "ぷかぷかー"
	done

SwimmerfJillAfterBattleText:
	text "いいもん　ジュゴンちゃんに"
	line "なぐさめて　もらうもん！"
	done

MahoganyGymGuideText:
	text "ヤナギさん<WA>#と　５０ねんも"
	line "つきあっている　つわもの！"

	para "こおりタイプ<NO>わざで"
	line "あいて<NO>#を"
	cont "こおらせるの<GA>とくい　という！"

	para "だったら　こっちは"
	line "もえる　じょうねつで　とかしてやれ！"
	done

MahoganyGymGuideWinText:
	text "ヤナギさんも　すごいが"
	line "かった　おまえも　すごかったぞ！"

	para "ねんれいを　こえた"
	line "あつい　バトル　だったぜ！"
	done

MahoganyGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 17, MAHOGANY_TOWN, 3
	warp_event  5, 17, MAHOGANY_TOWN, 3

	def_coord_events

	def_bg_events
	bg_event  3, 15, BGEVENT_READ, MahoganyGymStatue
	bg_event  6, 15, BGEVENT_READ, MahoganyGymStatue

	def_object_events
	object_event  5,  3, SPRITE_PRYCE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, MahoganyGymPryceScript, -1
	object_event  4,  6, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerSwimmermHal, -1
	object_event  0, 17, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerSwimmermPaton, -1
	object_event  9, 17, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerSwimmermDaryl, -1
	object_event  5,  9, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerSwimmerfLisa, -1
	object_event  2,  4, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerSwimmerfJill, -1
	object_event  7, 15, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, MahoganyGymGuideScript, -1
