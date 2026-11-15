	object_const_def
	const DAYOFWEEKSIBLINGSHOUSE_POKEDEX

DayOfWeekSiblingsHouse_MapScripts:
	def_scene_scripts

	def_callbacks

DayOfWeekSiblingsHousePokedexScript:
	opentext
	writetext DayOfWeekSiblingsHousePokedexText1
	yesorno
	iffalse .End
	writetext DayOfWeekSiblingsHousePokedexText2
	yesorno
	iffalse .End
	writetext DayOfWeekSiblingsHousePokedexText3
	waitbutton
.End:
	closetext
	end

DayOfWeekSiblingsHousePokedexText1:
	text "<⋯>ノートに　なにか　かいてある！"
	line "よみますか？"
	done

DayOfWeekSiblingsHousePokedexText2:
	text "<⋯>#　<TRAINER>に"
	line "きょうりょく　することが"
	cont "<WATASHI>たち　きょうだい<NO>よろこび"

	para "<TRAINER>に　はなしかけられたら"
	line "べんりな　どうぐを　あげましょう！"

	para "おとうと　いもうと　たちへ"
	line "ちょうじょ　つきこ　より<⋯>"

	para "つぎ<NO>ページも　よむ？"
	done

DayOfWeekSiblingsHousePokedexText3:
	text "げつようび<NO>つきこ"
	line "<⋯>　４０ばん　すいどう"

	para "かようび<NO>ひこ"
	line "<⋯>　２９<ROUTE>"

	para "すいようび<NO>みずお"
	line "<⋯>　いかりのみずうみ"

	para "もくようび　もくお"
	line "<⋯>　３６<ROUTE>"

	para "きんようび　かねこ"
	line "<⋯>　３２<ROUTE>"

	para "どようび　つちお"
	line "<⋯>　フスベ　シティ"

	para "にちようび　にちお"
	line "<⋯>　３７<ROUTE>"
	done

DayOfWeekSiblingsHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, ROUTE_26, 3
	warp_event  3,  7, ROUTE_26, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  3, SPRITE_POKEDEX, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DayOfWeekSiblingsHousePokedexScript, -1
