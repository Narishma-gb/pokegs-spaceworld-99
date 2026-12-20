	object_const_def
	const CERULEANCITY_COOLTRAINER_M
	const CERULEANCITY_SUPER_NERD
	const CERULEANCITY_SLOWPOKE
	const CERULEANCITY_COOLTRAINER_F
	const CERULEANCITY_FISHER
	const CERULEANCITY_YOUNGSTER

CeruleanCity_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CeruleanCityFlypointCallback

CeruleanCityFlypointCallback:
	setflag ENGINE_FLYPOINT_CERULEAN
	endcallback

CeruleanCityCooltrainerMScript:
	faceplayer
	opentext
	checkevent EVENT_RETURNED_MACHINE_PART
	iftrue .ReturnedMachinePart
	writetext CeruleanCityCooltrainerMText1
	waitbutton
	closetext
	end

.ReturnedMachinePart:
	writetext CeruleanCityCooltrainerMText2
	waitbutton
	closetext
	end

CeruleanCitySuperNerdScript:
	jumptextfaceplayer CeruleanCitySuperNerdText

CeruleanCitySlowbro:
	opentext
	writetext CeruleanCitySlowbroText1
	cry SLOWBRO
	promptbutton
	writetext CeruleanCitySlowbroText2
	waitbutton
	closetext
	end

CeruleanCityCooltrainerFScript:
	jumptextfaceplayer CeruleanCityCooltrainerFText

CeruleanCityFisherScript:
	faceplayer
	opentext
	checkevent EVENT_RETURNED_MACHINE_PART
	iftrue .ReturnedMachinePart
	checkevent EVENT_MET_ROCKET_GRUNT_AT_CERULEAN_GYM
	iftrue .MetCeruleanRocket
.ReturnedMachinePart:
	writetext CeruleanCityFisherText
	waitbutton
	closetext
	end

.MetCeruleanRocket:
	writetext CeruleanCityFisherRocketTipText
	waitbutton
	closetext
	end

CeruleanCityYoungsterScript:
	faceplayer
	opentext
	writetext CeruleanCityYoungsterText1
	waitbutton
	closetext
	checkevent EVENT_FOUND_BERSERK_GENE_IN_CERULEAN_CITY
	iffalse .BerserkGenePingsItemfinder
	end

.BerserkGenePingsItemfinder:
	waitsfx
	playsound SFX_SECOND_PART_OF_ITEMFINDER
	waitsfx
	playsound SFX_TRANSACTION
	waitsfx
	playsound SFX_SECOND_PART_OF_ITEMFINDER
	waitsfx
	playsound SFX_TRANSACTION
	waitsfx
	playsound SFX_SECOND_PART_OF_ITEMFINDER
	waitsfx
	playsound SFX_TRANSACTION
	waitsfx
	playsound SFX_SECOND_PART_OF_ITEMFINDER
	waitsfx
	playsound SFX_TRANSACTION
	waitsfx
	showemote EMOTE_SHOCK, CERULEANCITY_YOUNGSTER, 15
	turnobject CERULEANCITY_YOUNGSTER, LEFT
	opentext
	writetext CeruleanCityYoungsterText2
	waitbutton
	closetext
	end

CeruleanCitySign:
	jumptext CeruleanCitySignText

CeruleanGymSign:
	jumptext CeruleanGymSignText

CeruleanBikeShopSign:
	jumptext CeruleanBikeShopSignText

CeruleanPoliceSign:
	jumptext CeruleanPoliceSignText

CeruleanCapeSign:
	jumptext CeruleanCapeSignText

CeruleanLockedDoor:
	jumptext CeruleanLockedDoorText

CeruleanCityPokecenterSign:
	jumpstd PokecenterSignScript

CeruleanCityMartSign:
	jumpstd MartSignScript

CeruleanCityHiddenBerserkGene:
	hiddenitem BERSERK_GENE, EVENT_FOUND_BERSERK_GENE_IN_CERULEAN_CITY

CeruleanCityCooltrainerMText1:
	text "カントー<NO>はつでんしょなら"
	line "９<ROUTE><NO>さき　だよ"
	cont "じこ<GA>あったらしい　けどね"
	done

CeruleanCityCooltrainerMText2:
	text "ほほう！"
	line "すべて<NO>#を　あつめてる？"

	para "たいへん　だろうが"
	line "やりがいも　あるんだろうな"
	done

CeruleanCitySuperNerdText:
	text "きたに　ある　みさきは"
	line "おんなのこに　にんきの"
	cont "デートスポットさ！"
	done

CeruleanCitySlowbroText1:
	text "ヤドラン『やーあ？"
	done

CeruleanCitySlowbroText2:
	text "ヤドラン<WA>やるき　まんまん！"
	done

CeruleanCityCooltrainerFText:
	text "<WATASHI>と　ヤドラン<NO>コンビ"
	line "すごいんだから！"

	para "さあ　ヤドラン"
	line "ソニックブーム　だすのよ！"

	para "<⋯>　<⋯>　<⋯>！！"

	para "ヤドランの"
	line "ソニックブーム　さくれつ！"
	done

CeruleanCityFisherText:
	text "ハナダ　ジム<NO>カスミちゃん！"
	line "ぼく　ファンなんです！"
	done

CeruleanCityFisherRocketTipText:
	text "すごく　あやしい　ひとが"
	line "ハナダのみさきへ　いったよ！"
	done

CeruleanCityYoungsterText1:
	text "すっごく　つよい　#のいる"
	line "どうくつ<GA>あったんだよ！"
	done

CeruleanCityYoungsterText2:
	text "あれ<⋯>？"

	para "ぼく<NO>ダウジングマシンが"
	line "はんのう　してるぞ<⋯>？"
	done

CeruleanCitySignText:
	text "<KOKO_WA>ハナダ　シティ"
	line "ハナダ<WA>みずいろ　しんぴのいろ"
	done

CeruleanGymSignText:
	text "ハナダ　シティ　#ジム"
	line "リーダー　カスミ"
	cont "おてんば　にんぎょ"
	done

CeruleanBikeShopSignText:
	text "<⋯>チラシ<GA>はってある！"

	para "<⋯>ミラクル　サイクルは"
	line "ジョウト　コガネ　シティへ"
	cont "ひっこし　ました<⋯>"
	done

CeruleanPoliceSignText:
	text "<⋯>チラシ<GA>はってある！"

	para "ドロボー<WA>やめましょう"
	line "みんな　なかよく　あかるい　まち"
	cont "<⋯>　ハナダ　けいさつ　より"
	done

CeruleanCapeSignText:
	text "このさき　ハナダのみさき"
	done

CeruleanLockedDoorText:
	text "<⋯>　カギ<GA>かかっている！"
	done

CeruleanCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7, 15, CERULEAN_GYM_BADGE_SPEECH_HOUSE, 1
	warp_event 28, 17, CERULEAN_POLICE_STATION, 1
	warp_event 13, 19, CERULEAN_TRADE_SPEECH_HOUSE, 1
	warp_event 19, 21, CERULEAN_POKECENTER_1F, 1
	warp_event 30, 23, CERULEAN_GYM, 1
	warp_event 25, 29, CERULEAN_MART, 2

	def_coord_events

	def_bg_events
	bg_event 23, 23, BGEVENT_READ, CeruleanCitySign
	bg_event 27, 25, BGEVENT_READ, CeruleanGymSign
	bg_event 11, 29, BGEVENT_READ, CeruleanBikeShopSign
	bg_event 25, 17, BGEVENT_READ, CeruleanPoliceSign
	bg_event 23,  7, BGEVENT_READ, CeruleanCapeSign
	bg_event 14, 29, BGEVENT_READ, CeruleanLockedDoor
	bg_event 20, 21, BGEVENT_READ, CeruleanCityPokecenterSign
	bg_event 26, 29, BGEVENT_READ, CeruleanCityMartSign
	bg_event  2, 12, BGEVENT_ITEM, CeruleanCityHiddenBerserkGene

	def_object_events
	object_event 15, 23, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeruleanCityCooltrainerMScript, -1
	object_event 23, 15, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeruleanCitySuperNerdScript, -1
	object_event 20, 24, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeruleanCitySlowbro, -1
	object_event 21, 24, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeruleanCityCooltrainerFScript, -1
	object_event 30, 26, SPRITE_FISHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeruleanCityFisherScript, -1
	object_event  6, 12, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeruleanCityYoungsterScript, -1
