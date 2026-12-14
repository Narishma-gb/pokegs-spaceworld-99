	object_const_def
	const DRAGONSDENB1F_POKE_BALL1
	const DRAGONSDENB1F_CLAIR

DragonsDenB1F_MapScripts:
	def_scene_scripts

	def_callbacks

DragonsDenB1FDragonFangScript:
	giveitem DRAGON_FANG
	iffalse .BagFullDragonFang
	disappear DRAGONSDENB1F_POKE_BALL1
	opentext
	getitemname STRING_BUFFER_3, DRAGON_FANG
	writetext Text_FoundDragonFang
	playsound SFX_ITEM
	waitsfx
	itemnotify
	closetext
	readvar VAR_FACING
	ifequal RIGHT, .next
	sjump .next2
.next
	moveobject DRAGONSDENB1F_CLAIR, 34, 21
.next2
	appear DRAGONSDENB1F_CLAIR
	applymovement DRAGONSDENB1F_CLAIR, MovementDragonsDen_ClairWalksToYou
	turnobject PLAYER, DOWN
	opentext
	writetext ClairText_GiveDragonbreathDragonDen
	promptbutton
	waitsfx
	writetext DragonShrinePlayerReceivedRisingBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_RISINGBADGE
	specialphonecall SPECIALCALL_MASTERBALL
	writetext DragonShrineRisingBadgeExplanationText
	promptbutton
	verbosegiveitem TM_DRAGONBREATH, 1
	iffalse .ClairLastText
	setevent EVENT_GOT_TM24_DRAGONBREATH
	writetext ClairText_DescribeDragonbreathDragonDen
	promptbutton
	sjump .ClairLastText
.ClairLastText
	writetext ClairText_CollectedAllBadges
	waitbutton
	closetext
	applymovement DRAGONSDENB1F_CLAIR, MovementDragonsDen_ClairWalksAway
	disappear DRAGONSDENB1F_CLAIR
	end

.BagFullDragonFang:
	opentext
	getitemname STRING_BUFFER_3, DRAGON_FANG
	writetext Text_FoundDragonFang
	promptbutton
	writetext Text_NoRoomForDragonFang
	waitbutton
	closetext
	end

Text_FoundDragonFang:
	text "<PLAYER>は"
	line "@"
	text_ram wStringBuffer3
	text "を　みつけた！"
	done

Text_NoRoomForDragonFang:
	text "しかし　<PLAYER>は"
	line "これ　いじょう　どうぐを　もてない！"
	done

DragonShrineSignpost:
	jumptext DragonShrineSignpostText

DragonsDenB1FHiddenUltraBall:
	hiddenitem ULTRA_BALL, EVENT_DRAGONS_DEN_B1F_HIDDEN_ULTRA_BALL

DragonsDenB1FHiddenXAttack:
	hiddenitem X_ATTACK, EVENT_DRAGONS_DEN_B1F_HIDDEN_X_ATTACK

DragonsDenB1FHiddenMaxElixer:
	hiddenitem MAX_ELIXER, EVENT_DRAGONS_DEN_B1F_HIDDEN_MAX_ELIXER

MovementDragonsDen_ClairWalksToYou:
	step UP
	step UP
	step UP
	step UP
	step_end

MovementDragonsDen_ClairWalksAway:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

ClairText_GiveDragonbreathDragonDen:
	text "イブキ『どうやら"
	line "しゅぎょうを　おえたようね"

	para "わかったわ"
	line "あなた<NO>じつりょく　みとめます"
	cont "このバッジを　もって　いきなさい"
	done

DragonShrinePlayerReceivedRisingBadgeText:
	text "<PLAYER><WA>イブキから"
	line "ライジングバッジを　もらった！"
	done

DragonShrineRisingBadgeExplanationText:
	text "ライジングバッジを　もっていれば"
	line "どんな　たきも"
	cont "のぼれるように　なるわ"

	para "あと　すべて<NO>#が"
	line "あなたを　<TRAINER>として　みとめ"
	cont "どんな　めいれいにも　したがうわ！"

	para "それと　こ<NO><TM>も"
	line "もっていくと　いいわ"
	done

Text_ReceivedTM24: ; unreferenced
	text "<PLAYER><WA>イブキから"
	line "<TM>２４を　もらった！"
	done

ClairText_DescribeDragonbreathDragonDen:
	text "なかに　はいっているのは"
	line "りゅうのいぶき"

	para "<⋯>　べつに　シャレじゃ　ないわよ"
	line "いらないなら　むりして"
	cont "もっていかなくても　いいのよ"
	done

ClairText_CollectedAllBadges:
	text "すべて<NO>バッジ<GA>そろったようね"

	para "むかう<WA>セキエイこうげん"
	line "#リーグね"

	para "ばしょ<WA>しってる？"
	line "そうね　ここからだと"
	cont "まず<WA>ワカバタウンに　いくことね"

	para "そこから　なみのりで"
	line "ずっと　ひがしに　いくと　いいわ"
	cont "ただし　きびしい　みちのりよ"

	para "#リーグでも"
	line "まけたら　ゆるさないからね！"

	para "そうでないと　まけた"
	line "<WATASHI><GA>みじめに　なるでしょ！"
	done

DragonShrineSignpostText:
	text "りゅう<NO>ほこら"

	para "りゅうのあなに　いたと　いう"
	line "ドラゴン#を　まつる"
	done

DragonsDenB1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 20,  3, DRAGONS_DEN_1F, 3

	def_coord_events

	def_bg_events
	bg_event 18, 24, BGEVENT_READ, DragonShrineSignpost
	bg_event 31,  4, BGEVENT_ITEM, DragonsDenB1FHiddenUltraBall
	bg_event 21, 17, BGEVENT_ITEM, DragonsDenB1FHiddenXAttack
	bg_event 31, 15, BGEVENT_ITEM, DragonsDenB1FHiddenMaxElixer

	def_object_events
	object_event 35, 16, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DragonsDenB1FDragonFangScript, EVENT_DRAGONS_DEN_B1F_DRAGON_FANG
	object_event 35, 22, SPRITE_CLAIR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_DRAGONS_DEN_CLAIR
