Route7_MapScripts:
	def_scene_scripts

	def_callbacks

Route7UndergroundPathSign:
	jumptext Route7UndergroundPathSignText

Route7LockedDoor:
	jumptext Route7LockedDoorText

Route7UndergroundPathSignText:
	text "<⋯>　おしらせ<NO>チラシだ！"

	para "さいきん　ちかつうろで"
	line "マナー<NO>わるい　<TRAINER>たちが"
	cont "#　しょうぶを　しています"

	para "ふきん　じゅうみん　から"
	line "くじょう<GA>あったので"
	cont "ちかつうろを　へいさ　しました！"

	para "<⋯>　タマムシ　けいさつ　より"
	done

Route7LockedDoorText:
	text "カギ<GA>かかっている！"
	line "<⋯>あけられない！"
	done

Route7_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 15,  6, ROUTE_7_SAFFRON_GATE, 1
	warp_event 15,  7, ROUTE_7_SAFFRON_GATE, 2

	def_coord_events

	def_bg_events
	bg_event  5, 11, BGEVENT_READ, Route7UndergroundPathSign
	bg_event  6,  9, BGEVENT_READ, Route7LockedDoor

	def_object_events
