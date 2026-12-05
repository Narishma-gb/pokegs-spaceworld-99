	object_const_def
	const TINTOWER1F_PHARMACIST

TinTower1F_MapScripts:
	def_scene_scripts

	def_callbacks

TinTowerPharmacistScript:
	jumptextfaceplayer TinTowerPharmacistText

TinTowerPharmacistText:
	text "どろぼう？　おれが？"
	line "とんでもない！"

	para "オレ<WA>ここに　まいおりる　という"
	line "#<NO>なぞを　さぐってたの！"

	para "にしがわ<NO>とう<GA>やけてから"
	line "ここにいた　#は"
	cont "ずっと　そらを　とんでいるらしい"

	para "そこでだ<⋯>"
	line "とんでいる　#と　おなじ"
	cont "においがする　モノを　もっていれば"

	para "においに　さそわれて"
	line "やってくるって　すんぽう　だ！"

	para "そ<NO>においをだす　どうぐとは<⋯>"

	para "にじいろのハネ！"

	para "そうと　わかれば"
	line "さっそく　さがしに　いくと　するか！"
	done

TinTower1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 15, ECRUTEAK_CITY, 12
	warp_event 10, 15, ECRUTEAK_CITY, 12
	warp_event 10,  2, TIN_TOWER_2F, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 15, 13, SPRITE_PHARMACIST, SPRITEMOVEDATA_WANDER, 3, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TinTowerPharmacistScript, -1
