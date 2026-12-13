	object_const_def
	const BILLSOlderSisterSHOUSE_POKEFAN_F
	const BILLSOlderSisterSHOUSE_GRAMPS

BillsOlderSistersHouse_MapScripts:
	def_scene_scripts

	def_callbacks

BillsOlderSisterScript:
	jumptextfaceplayer BillsOlderSisterText

BillsGrandfatherScript:
	jumptextfaceplayer BillsGrandfatherText

BillsOlderSisterText:
	text "おじいさんを　つれて"
	line "いちど　くらいは"
	cont "ジョウト<NO>コガネ　シティへ"
	cont "いってみたい　ねえ"
	done

BillsGrandfatherText:
	text "おや？　あんた"
	line "マサキ<NO>ことを　しっとるのかね？"

	para "マサキ<WA>わし<NO>まごじゃ！"

	para "ちいさい　ころから"
	line "ものを　あつめるの<GA>すきな"
	cont "こども　じゃった！"
	done

BillsOlderSistersHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, FUCHSIA_CITY, 4
	warp_event  3,  7, FUCHSIA_CITY, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BillsOlderSisterScript, -1
	object_event  6,  4, SPRITE_GRAMPS, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BillsGrandfatherScript, -1
