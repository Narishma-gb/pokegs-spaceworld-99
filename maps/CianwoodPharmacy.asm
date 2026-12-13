	object_const_def
	const CIANWOODPHARMACY_PHARMACIST
	const CIANWOODPHARMACY_BIRD

CianwoodPharmacy_MapScripts:
	def_scene_scripts
	scene_script CianwoodPharmacyNoopScene ; unusable

	def_callbacks

CianwoodPharmacyNoopScene:
	end

CianwoodPharmacist:
	faceplayer
	opentext
	checkevent EVENT_GOT_SECRETPOTION_FROM_PHARMACY
	iftrue .Mart
	checkevent EVENT_JASMINE_EXPLAINED_AMPHYS_SICKNESS
	iffalse .Mart
	writetext PharmacistGiveSecretpotionText
	promptbutton
	giveitem SECRETPOTION
	writetext ReceivedSecretpotionText
	playsound SFX_KEY_ITEM
	waitsfx
	itemnotify
	setevent EVENT_GOT_SECRETPOTION_FROM_PHARMACY
	writetext PharmacistDescribeSecretpotionText
	waitbutton
	closetext
	end

.Mart:
	pokemart MARTTYPE_PHARMACY, MART_CIANWOOD
	closetext
	end

CianwoodPharmacyFearow:
	faceplayer
	opentext
	writetext CianwoodPharmacyFearowText
	cry FEAROW
	waitbutton
	closetext
	end

CianwoodPharmacyBookshelf:
	jumpstd PictureBookshelfScript

PharmacistGiveSecretpotionText:
	text "きみ<NO>#"
	line "そない　じゅうしょうと<WA>おもえんが"
	cont "なにごとか　こまっとるのかね？"

	para "<⋯>　<⋯>　<⋯>"

	para "ふーむ"
	line "とうだい<NO>#がな"

	para "わかった！"
	line "それなら　こ<NO>くすりやな"
	cont "もっていきよし"
	done

ReceivedSecretpotionText:
	text "<PLAYER>は"
	line "ひでんのくすりを　あずかった！"
	done

PharmacistDescribeSecretpotionText:
	text "わし<NO>ひでんのくすりは"
	line "ききめ　つよすぎるからな"
	cont "よほどのことでないと　あげないのや"
	done

CianwoodPharmacyFearowText:
	text "オニドリル『キュイン！"
	done

CianwoodPharmacy_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, CIANWOOD_CITY, 4
	warp_event  3,  7, CIANWOOD_CITY, 4

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, CianwoodPharmacyBookshelf
	bg_event  1,  1, BGEVENT_READ, CianwoodPharmacyBookshelf

	def_object_events
	object_event  2,  3, SPRITE_PHARMACIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CianwoodPharmacist, -1
	object_event  6,  4, SPRITE_BIRD, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CianwoodPharmacyFearow, -1
