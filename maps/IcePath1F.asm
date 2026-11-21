	object_const_def
	const ICEPATH1F_POKE_BALL1

IcePath1F_MapScripts:
	def_scene_scripts

	def_callbacks

IcePath1FHMWaterfall:
	itemball HM_WATERFALL

IcePath1FHiddenFullHeal:
	hiddenitem FULL_HEAL, EVENT_ICE_PATH_1F_HIDDEN_FULL_HEAL

IcePath1FHiddenUltraBall:
	hiddenitem ULTRA_BALL, EVENT_ICE_PATH_1F_HIDDEN_ULTRA_BALL

IcePath1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 19, ROUTE_44, 1
	warp_event 36, 27, BLACKTHORN_CITY, 7
	warp_event 37,  5, ICE_PATH_B1F, 1
	warp_event 37, 13, ICE_PATH_B1F, 7

	def_coord_events

	def_bg_events
	bg_event 32, 22, BGEVENT_ITEM, IcePath1FHiddenFullHeal
	bg_event 32, 23, BGEVENT_ITEM, IcePath1FHiddenUltraBall

	def_object_events
	object_event 31,  7, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, IcePath1FHMWaterfall, EVENT_GOT_HM07_WATERFALL
