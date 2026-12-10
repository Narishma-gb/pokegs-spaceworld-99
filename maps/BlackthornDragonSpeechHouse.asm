	object_const_def
	const BLACKTHORNDRAGONSPEECHHOUSE_GRANNY
	const BLACKTHORNDRAGONSPEECHHOUSE_EKANS

BlackthornDragonSpeechHouse_MapScripts:
	def_scene_scripts

	def_callbacks

BlackthornDragonSpeechHouseGrannyScript:
	jumptextfaceplayer BlackthornDragonSpeechHouseGrannyText

BlackthornDragonSpeechHouseDratiniScript:
	opentext
	writetext BlackthornDragonSpeechHouseDratiniText
	cry DRATINI
	waitbutton
	closetext
	end

BlackthornDragonSpeechHousePictureBookshelf:
	jumpstd PictureBookshelfScript

BlackthornDragonSpeechHouseMagazineBookshelf:
	jumpstd MagazineBookshelfScript

BlackthornDragonSpeechHouseGrannyText:
	text "イブキや　ワタルは"
	line "ここで　しゅぎょうを　つんで"
	cont "#<TRAINER>　としての"
	cont "じつりょくを　みがいたのじゃ！"
	done

BlackthornDragonSpeechHouseDratiniText:
	text "ミニリュウ『リュー"
	done

BlackthornDragonSpeechHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, BLACKTHORN_CITY, 2
	warp_event  3,  7, BLACKTHORN_CITY, 2

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, BlackthornDragonSpeechHouseMagazineBookshelf
	bg_event  1,  1, BGEVENT_READ, BlackthornDragonSpeechHousePictureBookshelf

	def_object_events
	object_event  2,  3, SPRITE_GRANNY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BlackthornDragonSpeechHouseGrannyScript, -1
	object_event  5,  5, SPRITE_EKANS, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, BlackthornDragonSpeechHouseDratiniScript, -1
