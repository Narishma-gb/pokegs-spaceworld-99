	object_const_def
	const MOUNTMORTAR1FOUTSIDE_KIYO

MountMortar1FOutside_MapScripts:
	def_scene_scripts

	def_callbacks

MountMortar1FOutsideKiyoScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_TYROGUE_FROM_KIYO
	iftrue .GotTyrogue
	checkevent EVENT_BEAT_BLACKBELT_KIYO
	iftrue .BeatKiyo
	writetext MountMortar1FOutsideKiyoIntroText
	waitbutton
	closetext
	winlosstext MountMortar1FOutsideKiyoWinText, 0
	loadtrainer BLACKBELT_T, KIYO
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BLACKBELT_KIYO
	opentext
.BeatKiyo:
	writetext MountMortar1FOutsideTyrogueRewardText
	promptbutton
	waitsfx
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .NoRoom
	writetext MountMortar1FOutsideReceiveMonText
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke TYROGUE, 10
	setevent EVENT_GOT_TYROGUE_FROM_KIYO
.GotTyrogue:
	writetext MountMortar1FOutsideKiyoGotTyrogueText
	waitbutton
	closetext
	end

.NoRoom:
	writetext MountMortar1FOutsideKiyoFullPartyText
	waitbutton
	closetext
	end

MountMortar1FOutsideKiyoIntroText:
	text "オスッ！"
	line "わし<GA>カラテ　だいおう　である！"

	para "くらい　どうくつで　ひとり"
	line "しゅぎょうを　する　おとこだ！"

	para "おい！"
	line "おぬし！"
	cont "わしと　たたかえっ！"
	cont "トオリャー！"
	done

MountMortar1FOutsideKiyoWinText:
	text "ウオリャ！"
	line "だー！　やられたあー！"
	done

MountMortar1FOutsideTyrogueRewardText:
	text "むむ<⋯>　むねんっ！"
	line "まだ　しゅぎょう<GA>たりぬか<⋯>！"

	para "くやしい<GA>まけ<WA>まけ！"
	line "いさぎよく　みとめるぞ！"

	para "おぬし！　かった　あかしとして"
	line "わし<NO>だいじな"
	cont "かくとう　#を　わたす！"
	done

MountMortar1FOutsideReceiveMonText:
	text "<PLAYER><WA>カラテ　だいおうから"
	line "ゴングを　もらった！"
	done

MountMortar1FOutsideKiyoGotTyrogueText:
	text "ゴング<WA>かくとうタイプ！"

	para "そだてると　つよーい　#に"
	line "しんか　するらしいのだ！"

	para "おぬしも　がんばれっ！"
	line "わしも　しゅぎょうを　つづけるのだ！"
	cont "ウオッスッ！"
	done

MountMortar1FOutsideKiyoFullPartyText:
	text "ウスッ！"
	line "いっぱいで　もてないぞ！"
	done

MountMortar1FOutside_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3, 33, ROUTE_42, 3
	warp_event 17, 33, ROUTE_42, 4
	warp_event 37, 33, ROUTE_42, 5
	warp_event 17,  5, MOUNT_MORTAR_2F_INSIDE, 1
	warp_event 11, 21, MOUNT_MORTAR_1F_INSIDE, 1
	warp_event 29, 21, MOUNT_MORTAR_1F_INSIDE, 2
	warp_event 17, 29, MOUNT_MORTAR_B1F, 2
	warp_event  7, 13, MOUNT_MORTAR_1F_INSIDE, 3
	warp_event 33, 13, MOUNT_MORTAR_1F_INSIDE, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 31, 18, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, MountMortar1FOutsideKiyoScript, -1
