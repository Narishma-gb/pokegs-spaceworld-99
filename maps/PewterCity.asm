	object_const_def
	const PEWTERCITY_COOLTRAINER_F
	const PEWTERCITY_BUG_CATCHER
	const PEWTERCITY_GRAMPS

PewterCity_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PewterCityFlypointCallback

PewterCityFlypointCallback:
	setflag ENGINE_FLYPOINT_PEWTER
	endcallback

PewterCityCooltrainerFScript:
	jumptextfaceplayer PewterCityCooltrainerFText

PewterCityBugCatcherScript:
	jumptextfaceplayer PewterCityBugCatcherText

PewterCityGrampsScript:
	faceplayer
	opentext
	checkver
	iftrue .RainbowWing
	checkevent EVENT_GOT_SILVER_WING
	iftrue .GotSilverWing
	writetext PewterCityGrampsText
	promptbutton
	verbosegiveitem SILVER_WING
	setevent EVENT_GOT_SILVER_WING
	closetext
	end

.GotSilverWing:
	writetext PewterCityGrampsText_GotSilverWing
	waitbutton
	closetext
	end

.RainbowWing:
	checkevent EVENT_GOT_RAINBOW_WING
	iftrue .GotSilverWing
	writetext PewterCityGrampsText
	promptbutton
	verbosegiveitem RAINBOW_WING
	setevent EVENT_GOT_RAINBOW_WING
	setevent EVENT_TEAM_ROCKET_DISBANDED
	closetext
	end

PewterCitySign:
	jumptext PewterCitySignText

PewterGymSign:
	jumptext PewterGymSignText

PewterMuseumSign:
	jumptext PewterMuseumSignText

PewterCityMtMoonGiftShopSign:
	jumptext PewterCityMtMoonGiftShopSignText

PewterCityWelcomeSign:
	jumptext PewterCityWelcomeSignText

PewterCityPokecenterSign:
	jumpstd PokecenterSignScript

PewterCityMartSign:
	jumpstd MartSignScript

PewterCityCooltrainerFText:
	text "ニビ<NO>ジムに<WA>いった？"

	para "いわタイプ<NO>#を　つかう"
	line "ジム　リーダー<GA>いるわよ！"
	done

PewterCityBugCatcherText:
	text "よるに　なると　おつきみやまに"
	line "ピッピ<GA>やってくる　らしいよ"

	para "まいにちじゃ　ない　みたいだけど"
	done

PewterCityGrampsText:
	text "ほう！"
	line "ジョウトから　はるばる　きたのか！"

	para "うむ　なつかしいの"
	line "わしも　わかいころ　ジョウトで"
	cont "<TRAINER>しゅぎょうを　してたのだ"

	para "きみに<WA>したしみ<GA>わくよ"
	line "ジョウトで　みつけた　このハネ"
	cont "きみに　おゆずりしようぞ！"
	done

PewterCityGrampsText_GotSilverWing:
	text "いろんな　ところへ　いき"
	line "いろんな　はっけんを　する"
	cont "それ<GA>たび<NO>だいごみ　なんだ"
	done

PewterCitySignText:
	text "<KOKO_WA>ニビ　シティ"
	line "ニビ<WA>はいいろ　いし<NO>いろ"
	done

PewterGymSignText:
	text "ニビ　シティ　#ジム"
	line "リーダー　タケシ"
	cont "つよくて　かたい　いし<NO>おとこ"
	done

PewterMuseumSignText:
	text "<⋯>　チラシ<GA>はって　ある！"

	para "ニビ　かがく　はくぶつかんは"
	line "かいそう　こうじのため　へいさちゅう"
	done

PewterCityMtMoonGiftShopSignText:
	text "<⋯>　チラシ<GA>はって　ある！"

	para "おつきみやま　みやげものやが"
	line "オープン　しました！"
	done

PewterCityWelcomeSignText:
	text "ようこそ　ニビ　シティへ！"
	done

PewterCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 29, 13, PEWTER_NIDORAN_SPEECH_HOUSE, 1
	warp_event 16, 17, PEWTER_GYM, 1
	warp_event 23, 17, PEWTER_MART, 2
	warp_event 13, 25, PEWTER_POKECENTER_1F, 1
	warp_event  7, 29, PEWTER_SNOOZE_SPEECH_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 25, 23, BGEVENT_READ, PewterCitySign
	bg_event 11, 17, BGEVENT_READ, PewterGymSign
	bg_event 15,  9, BGEVENT_READ, PewterMuseumSign
	bg_event 33, 19, BGEVENT_READ, PewterCityMtMoonGiftShopSign
	bg_event 19, 29, BGEVENT_READ, PewterCityWelcomeSign
	bg_event 14, 25, BGEVENT_READ, PewterCityPokecenterSign
	bg_event 24, 17, BGEVENT_READ, PewterCityMartSign

	def_object_events
	object_event 19, 11, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterCityCooltrainerFScript, -1
	object_event 14, 29, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterCityBugCatcherScript, -1
	object_event 29, 17, SPRITE_GRAMPS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterCityGrampsScript, -1
