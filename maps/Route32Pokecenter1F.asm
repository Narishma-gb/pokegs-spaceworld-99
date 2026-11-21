	object_const_def
	const ROUTE32POKECENTER1F_NURSE
	const ROUTE32POKECENTER1F_FISHING_GURU
	const ROUTE32POKECENTER1F_COOLTRAINER_F
	const ROUTE32POKECENTER1F_RHYDON

Route32Pokecenter1F_MapScripts:
	def_scene_scripts

	def_callbacks

Route32Pokecenter1FNurseScript:
	jumpstd PokecenterNurseScript

Route32Pokecenter1FFishingGuruScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_OLD_ROD
	iftrue .GotOldRod
	writetext Route32Pokecenter1FFishingGuruText_Question
	yesorno
	iffalse .Refused
	writetext Route32Pokecenter1FFishingGuruText_Yes
	promptbutton
	verbosegiveitem OLD_ROD
	writetext Route32Pokecenter1FFishingGuruText_GiveOldRod
	waitbutton
	closetext
	setevent EVENT_GOT_OLD_ROD
	end

.Refused:
	writetext Route32Pokecenter1FFishingGuruText_No
	waitbutton
	closetext
	end

.GotOldRod:
	writetext Route32Pokecenter1FFishingGuruText_After
	waitbutton
	closetext
	end

Route32Pokecenter1FCooltrainerFScript:
	jumptextfaceplayer Route32Pokecenter1FCooltrainerFText

Route32Pokecenter1FQuagsireScript:
	opentext
	writetext Route32Pokecenter1FQuagsireText
	cry QUAGSIRE
	waitbutton
	closetext
	end

Route32Pokecenter1FFishingGuruText_Question:
	text "ここいら<WA>つりのめいしょ　でねえ"
	line "みんな<GA>つっているのを　みて"
	cont "きみも　つり<GA>したくなったろ？"

	para "よかったら　<WATASHI>の"
	line "つりざお　わけて　あげようか？"
	done

Route32Pokecenter1FFishingGuruText_Yes:
	text "うれしいねえ！　これで　きみも"
	line "つりびと<NO>なかまいり　だねえ"
	done

Route32Pokecenter1FFishingGuruText_GiveOldRod:
	text "つり<WA>いいよお！"

	para "みず<NO>ある　ところなら"
	line "うみ　だろう<GA>かわ　だろうが"
	cont "どんどん　つりざおを　つかってねえ！"
	done

Route32Pokecenter1FFishingGuruText_No:
	text "あらら"
	line "そりゃ　ざんねん　だねえ"
	done

Route32Pokecenter1FFishingGuruText_After:
	text "よっ！　しょうねん"
	line "つり<NO>ちょうし<WA>どうだい？"
	done

Route32Pokecenter1FCooltrainerFText:
	text "うーん　#に"
	line "なに　もたせるか　まよっちゃうな"

	para "こうげきりょくを　つよくする"
	line "どうぐに　しようかな"
	done

Route32Pokecenter1FQuagsireText:
	text "ヌオー『ぐぎょ！"
	done

Route32Pokecenter1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  7, ROUTE_32, 1
	warp_event  4,  7, ROUTE_32, 1
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route32Pokecenter1FNurseScript, -1
	object_event  1,  4, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route32Pokecenter1FFishingGuruScript, -1
	object_event  6,  2, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route32Pokecenter1FCooltrainerFScript, -1
	object_event  7,  2, SPRITE_RHYDON, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route32Pokecenter1FQuagsireScript, -1
