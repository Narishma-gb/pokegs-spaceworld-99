	object_const_def
	const ROUTE2GATE_SCIENTIST

Route2Gate_MapScripts:
	def_scene_scripts

	def_callbacks

Route2GateScientistScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_SACRED_ASH
	iftrue .GotSacredAsh
	writetext Route2GateScientistText
	promptbutton
	verbosegiveitem SACRED_ASH, 1
	iffalse .NoRoom
	setevent EVENT_GOT_SACRED_ASH
.GotSacredAsh:
	writetext Route2GateScientistText_GotSacredAsh
	waitbutton
.NoRoom:
	closetext
	end

Route2GateScientistText:
	text "あなた<GA><PLAYER>くん？"

	para "オーキドはかせが"
	line "マサラ<NO>けんきゅうじょで"
	cont "まってますよ！"

	para "そうそう　これを　<WATASHI>てくれと"
	line "オーキドはかせから　あずかってます"
	done

Route2GateScientistText_GotSacredAsh:
	text "せいなるはい　は"
	line "ひんし　した　すべて<NO>#を"
	cont "げんきに　かいふくする"
	cont "すばらしい　どうぐですよ！"
	done

Route2Gate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  0, ROUTE_2, 3
	warp_event  5,  0, ROUTE_2, 4
	warp_event  4,  7, ROUTE_2, 2
	warp_event  5,  7, ROUTE_2, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  6,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route2GateScientistScript, -1
