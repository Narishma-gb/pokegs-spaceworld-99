	object_const_def
	const DARKCAVEBLACKTHORNENTRANCE_PHARMACIST
	const DARKCAVEBLACKTHORNENTRANCE_POKE_BALL1
	const DARKCAVEBLACKTHORNENTRANCE_POKE_BALL2

DarkCaveBlackthornEntrance_MapScripts:
	def_scene_scripts

	def_callbacks

DarkCaveBlackthornEntrancePharmacistScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_BLACKGLASSES_IN_DARK_CAVE
	iftrue .GotBlackglasses
	writetext DarkCaveBlackthornEntrancePharmacistText1
	promptbutton
	verbosegiveitem BLACKGLASSES
	iffalse .PackFull
	setevent EVENT_GOT_BLACKGLASSES_IN_DARK_CAVE
.GotBlackglasses:
	writetext DarkCaveBlackthornEntrancePharmacistText2
	waitbutton
.PackFull:
	closetext
	end

DarkCaveBlackthornEntranceMaxPotion:
	itemball MAX_POTION

DarkCaveBlackthornEntranceTMSnore:
	itemball TM_SNORE

DarkCaveBlackthornEntranceHiddenElixer:
	hiddenitem ELIXER, EVENT_DARK_CAVE_BLACKTHORN_ENTRANCE_HIDDEN_ELIXER

DarkCaveBlackthornEntrancePharmacistText1:
	text "うわ！　びっくりした！"

	para "くろいメガネを　かけてるから"
	line "ぜんぜん　きづかなかった！"

	para "ここで　なにしてるかって？"

	para "まあ　いいじゃないか"
	line "きみにも　くろいメガネを　あげるから"
	cont "きに　しないでよ"
	done

DarkCaveBlackthornEntrancePharmacistText2:
	text "くろいメガネ<⋯>"
	line "#に　もたせると　あくタイプの"
	cont "わざ<NO>こうげきりょく<GA>あがるんだ"
	done

DarkCaveBlackthornEntrance_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 23,  3, ROUTE_45, 1
	warp_event  3, 25, DARK_CAVE_VIOLET_ENTRANCE, 2

	def_coord_events

	def_bg_events
	bg_event 11, 11, BGEVENT_ITEM, DarkCaveBlackthornEntranceHiddenElixer

	def_object_events
	object_event  7,  3, SPRITE_PHARMACIST, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DarkCaveBlackthornEntrancePharmacistScript, -1
	object_event 21, 24, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, DarkCaveBlackthornEntranceMaxPotion, EVENT_DARK_CAVE_BLACKTHORN_ENTRANCE_MAX_POTION
	object_event  7, 22, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, DarkCaveBlackthornEntranceTMSnore, EVENT_DARK_CAVE_BLACKTHORN_ENTRANCE_TM_SNORE
