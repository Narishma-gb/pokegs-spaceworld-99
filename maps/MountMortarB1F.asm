	object_const_def
	const MOUNTMORTARB1F_POKE_BALL1
	const MOUNTMORTARB1F_POKE_BALL2
	const MOUNTMORTARB1F_POKE_BALL3
	const MOUNTMORTARB1F_BOULDER

MountMortarB1F_MapScripts:
	def_scene_scripts

	def_callbacks

MountMortarB1FBoulder:
	jumpstd StrengthBoulderScript

MountMortarB1FSilverPowder:
	itemball SILVERPOWDER

MountMortarB1FMaxPotion:
	itemball MAX_POTION

MountMortarB1FEscapeRope:
	itemball ESCAPE_ROPE

MountMortarB1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  3, MOUNT_MORTAR_1F_INSIDE, 5
	warp_event 19, 29, MOUNT_MORTAR_1F_OUTSIDE, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event 13,  4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, MountMortarB1FSilverPowder, EVENT_MOUNT_MORTAR_B1F_SILVER_POWDER
	object_event 31, 17, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, MountMortarB1FMaxPotion, EVENT_MOUNT_MORTAR_B1F_MAX_POTION
	object_event 21, 33, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, MountMortarB1FEscapeRope, EVENT_MOUNT_MORTAR_B1F_ESCAPE_ROPE
	object_event  9, 10, SPRITE_BOULDER, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MountMortarB1FBoulder, -1
