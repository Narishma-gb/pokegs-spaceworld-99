	object_const_def
	const RADIOTOWER4F_FISHER
	const RADIOTOWER4F_TEACHER
	const RADIOTOWER4F_GROWLITHE
	const RADIOTOWER4F_ROCKET1
	const RADIOTOWER4F_ROCKET2
	const RADIOTOWER4F_ROCKET_GIRL
	const RADIOTOWER4F_SCIENTIST

RadioTower4F_MapScripts:
	def_scene_scripts

	def_callbacks

RadioTower4FFisherScript:
	jumptextfaceplayer RadioTower4FFisherText

RadioTower4FDJMaryScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_PINK_BOW_FROM_MARY
	iftrue .GotPinkBow
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue .ClearedRockets
	writetext RadioTower4FDJMaryText
	waitbutton
	closetext
	end

.ClearedRockets:
	writetext RadioTower4FDJMaryText_ClearedRockets
	promptbutton
	verbosegiveitem PINK_BOW
	iffalse .NoRoom
	writetext RadioTower4FDJMaryText_GivePinkBow
	waitbutton
	closetext
	setevent EVENT_GOT_PINK_BOW_FROM_MARY
	end

.GotPinkBow:
	writetext RadioTower4FDJMaryText_After
	waitbutton
.NoRoom:
	closetext
	end

RadioTowerMeowth:
	opentext
	writetext RadioTowerMeowthText
	cry MEOWTH
	waitbutton
	closetext
	end

TrainerGruntM10:
	trainer GRUNTM, GRUNTM_10, EVENT_BEAT_ROCKET_GRUNTM_10, GruntM10SeenText, GruntM10BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM10AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntM22:
	trainer GRUNTM, GRUNTM_22, EVENT_BEAT_ROCKET_GRUNTM_22, GruntM22SeenText, GruntM22BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM22AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntF4:
	trainer GRUNTF, GRUNTF_4, EVENT_BEAT_ROCKET_GRUNTF_4, GruntF4SeenText, GruntF4BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntF4AfterBattleText
	waitbutton
	closetext
	end

TrainerSupernerdNorton:
	trainer SUPER_NERD, NORTON, EVENT_BEAT_SUPER_NERD_NORTON, SupernerdNortonSeenText, SupernerdNortonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SupernerdNortonAfterBattleText
	waitbutton
	closetext
	end

RadioTower4FProductionSign:
	jumptext RadioTower4FProductionSignText

RadioTower4FStudio2Sign:
	jumptext RadioTower4FStudio2SignText

RadioTower4FFisherText:
	text "とうだいに　あそびに　いったとき"
	line "ラジオを　きいたら"
	cont "しらない　ほうそう<GA>きこえてきたよ"
	done

RadioTower4FDJMaryText:
	text "クルミ『どうして<⋯>"
	line "こんな　めに　あうの<⋯>？"

	para "ニャースちゃん　たすけてー！"
	done

RadioTower4FDJMaryText_ClearedRockets:
	text "クルミ『あっ　きみー"
	line "あたしを　たすけてくれた　ひとだー"

	para "じゃあ　これ"
	line "あたし<NO>きもち！"
	done

RadioTower4FDJMaryText_GivePinkBow:
	text "クルミ『それって　ノーマルタイプの"
	line "#に　ぴったりって　かんじ！"
	done

RadioTower4FDJMaryText_After:
	text "クルミ『<WATASHI>と　オーキドはかせの"
	line "#こうざ　きいてねー！"
	done

RadioTowerMeowthText:
	text "ニャース『<⋯>　にゃあ"
	done

GruntM10SeenText:
	text "きょくちょうを　たすけだす　つもりか"
	line "それ<WA>むり　ってもんだ"
	cont "ここで　おれに　たおされちまうからな"
	done

GruntM10BeatenText:
	text "オー　マイガッ！"
	done

GruntM10AfterBattleText:
	text "なんてこったい！"
	line "おれ<GA>たおされちまう　とは"
	done

GruntM22SeenText:
	text "まちな！　<ROCKET>の"
	line "とりで　といわれた　こ<NO>オレだ！"
	cont "これいじょう　さきに<WA>いかせない！"
	done

GruntM22BeatenText:
	text "とりで<GA>くずれた<⋯>"
	done

GruntM22AfterBattleText:
	text "おまえを　そんけい　して"
	line "ちゅうこく　してやろう"

	para "いまからでも　おそくはない"
	line "ひきかえした　ほう<GA>いいぞ<⋯>"
	done

GruntF4SeenText:
	text "#<GA>かわいくないのか　って？"
	line "そうねえ　ここで　あんた<NO>#"
	cont "たおしたら　かわいいわねえ"
	done

GruntF4BeatenText:
	text "もう！"
	line "やくに　たたないんだから！"
	done

GruntF4AfterBattleText:
	text "あたし<WA>あたし<GA>かわいいの！"
	line "#なんて　どうでも　いいわ！"
	done

SupernerdNortonSeenText:
	text "すばらしい！"

	para "こ<NO>ラジオとう<NO>しせつ　なら"
	line "<WATASHI>たち<NO>やぼうを　かなえられる"
	done

SupernerdNortonBeatenText:
	text "ふむふむ"
	line "いだいな　けいかく<NO>まえに"
	cont "じゃま<WA>つきものと　いうわけか"
	done

SupernerdNortonAfterBattleText:
	text "きみ　なんかに　じゃま　される"
	line "<ROCKET>　だと　おもってるのか？"
	done

RadioTower4FProductionSignText:
	text "４かい　<⋯>　せいさくしつ"
	done

RadioTower4FStudio2SignText:
	text "４かい　<⋯>　だい２スタジオ"
	done

RadioTower4F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  0, RADIO_TOWER_5F, 1
	warp_event  9,  0, RADIO_TOWER_3F, 2
	warp_event 12,  0, RADIO_TOWER_5F, 2
	warp_event 17,  0, RADIO_TOWER_3F, 3

	def_coord_events

	def_bg_events
	bg_event  7,  0, BGEVENT_READ, RadioTower4FProductionSign
	bg_event 15,  0, BGEVENT_READ, RadioTower4FStudio2Sign

	def_object_events
	object_event  6,  4, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RadioTower4FFisherScript, EVENT_RADIO_TOWER_CIVILIANS_AFTER
	object_event 14,  6, SPRITE_TEACHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RadioTower4FDJMaryScript, -1
	object_event 12,  7, SPRITE_GROWLITHE, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RadioTowerMeowth, -1
	object_event  5,  6, SPRITE_ROCKET, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM10, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 14,  1, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 2, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerGruntM22, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 12,  4, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerGruntF4, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  4,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 4, TrainerSupernerdNorton, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
