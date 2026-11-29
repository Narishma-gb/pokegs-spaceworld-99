	object_const_def
	const ECRUTEAKTINTOWERENTRANCE_SAGE1
	const ECRUTEAKTINTOWERENTRANCE_SAGE2
	const ECRUTEAKTINTOWERENTRANCE_GRAMPS

EcruteakTinTowerEntrance_MapScripts:
	def_scene_scripts

	def_callbacks

EcruteakTinTowerEntranceSageScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_RAINBOW_WING
	iftrue .GotRainbowWing
	writetext EcruteakTinTowerEntranceSageText
	waitbutton
	closetext
	end

.GotRainbowWing:
	writetext EcruteakTinTowerEntranceSageText_GotRainbowWing
	waitbutton
	closetext
	end

EcruteakTinTowerEntranceWanderingSageScript:
	jumptextfaceplayer EcruteakTinTowerEntranceWanderingSageText

EcruteakTinTowerEntranceGrampsScript:
	jumptextfaceplayer EcruteakTinTowerEntranceGrampsText

EcruteakTinTowerEntranceSageText:
	text "このさき<NO>すずのとうに"
	line "なにやら　ぬすっとが"
	cont "しのびこんだ　ようす<⋯>"

	para "です<GA>#<TRAINER>でない"
	line "<WATASHI>たちに　なに<GA>できましょう"
	cont "オロオロ<⋯>"
	done

EcruteakTinTowerEntranceSageText_GotRainbowWing:
	text "すずのとう<GA>ゆれた！"

	para "きっと　いちばん　うえに"
	line "#<GA>もどってきたのです！"
	done

EcruteakTinTowerEntranceWanderingSageText:
	text "こ<NO>さきにある　すずのとうは"
	line "おおぞらを　とぶ　#が"
	cont "やすむ　ばしょ　として　つくらました"
	done

EcruteakTinTowerEntranceGrampsText:
	text "２つ<NO>とうに"
	line "２ひき<NO>#<⋯>"

	para "しかし　とう<GA>１つ　やけていらい"
	line "#も　とびたったまま　じゃ<⋯>"
	done

EcruteakTinTowerEntrance_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 17, ECRUTEAK_CITY, 3
	warp_event  5, 17, ECRUTEAK_CITY, 3
	warp_event  5,  3, ECRUTEAK_TIN_TOWER_ENTRANCE, 4
	warp_event 17, 15, ECRUTEAK_TIN_TOWER_ENTRANCE, 3
	warp_event 17,  3, ECRUTEAK_TIN_TOWER_BACK_ENTRANCE, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  6, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakTinTowerEntranceSageScript, -1
	object_event  6,  9, SPRITE_SAGE, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakTinTowerEntranceWanderingSageScript, -1
	object_event  3, 11, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakTinTowerEntranceGrampsScript, -1
