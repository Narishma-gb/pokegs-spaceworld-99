	object_const_def
	const GOLDENRODFLOWERSHOP_TEACHER
	const GOLDENRODFLOWERSHOP_FLORIA

GoldenrodFlowerShop_MapScripts:
	def_scene_scripts

	def_callbacks

FlowerShopTeacherScript:
	checkevent EVENT_GOT_SQUIRTBOTTLE
	iftrue .Lalala
	faceplayer
	opentext
	writetext GoldenrodFlowerShopTeacherGrowingTreesText
	promptbutton
	verbosegiveitem SQUIRTBOTTLE
	setevent EVENT_GOT_SQUIRTBOTTLE
	closetext

.Lalala:
	turnobject GOLDENRODFLOWERSHOP_TEACHER, LEFT
	opentext
	writetext GoldenrodFlowerShopTeacherLalalaHavePlentyOfWaterText
	waitbutton
	closetext
	end

FlowerShopFloriaScript:
	jumptextfaceplayer GoldenrodFlowerShopFloriaText

FlowerShopShelf1: ; unreferenced
	jumpstd PictureBookshelfScript

FlowerShopShelf2: ; unreferenced
	jumpstd MagazineBookshelfScript

FlowerShopRadio: ; unreferenced
	jumpstd Radio2Script

GoldenrodFlowerShopTeacherGrowingTreesText:
	text "コガネって　とかい　だから"
	line "みどり<GA>すくないでしょ"
	cont "なんだか　おちつかないのよね"

	para "だから　こうして　いえ<NO>なかで"
	line "きを　そだててるの"

	para "よかったら　あなたも"
	line "いろんな　きに　おみずを　あげて"
	done

GoldenrodFlowerShopPlayerReceivedSquirtbottle: ; unreferenced
	text "<PLAYER>は"
	line "ゼニガメじょうろを　もらった！"
	done

GoldenrodFlowerShopTeacherLalalaHavePlentyOfWaterText:
	text "ラララ　ララララ"
	line "たーっぷり　おみずを　あげるわよ"
	done

GoldenrodFlowerShopFloriaText:
	text "うごく　き　って　しってる？"

	para "おみずを　かけてあげたら"
	line "おどろいて　とびあがったの"
	cont "とても　おもしろかったよ　フフフ"
	done

GoldenrodFlowerShop_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, GOLDENROD_CITY, 6
	warp_event  3,  7, GOLDENROD_CITY, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  4, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, FlowerShopTeacherScript, -1
	object_event  5,  6, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, FlowerShopFloriaScript, -1
