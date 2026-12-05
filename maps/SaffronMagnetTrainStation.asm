	object_const_def
	const SAFFRONMAGNETTRAINSTATION_OFFICER
	const SAFFRONMAGNETTRAINSTATION_GYM_GUIDE
	const SAFFRONMAGNETTRAINSTATION_TEACHER
	const SAFFRONMAGNETTRAINSTATION_LASS

SaffronMagnetTrainStation_MapScripts:
	def_scene_scripts
	scene_script SaffronMagnetTrainStationNoopScene, SCENE_SAFFRONMAGNETTRAINSTATION_ARRIVE_FROM_GOLDENROD

	def_callbacks

SaffronMagnetTrainStationNoopScene:
	end

SaffronMagnetTrainStationOfficerScript:
	faceplayer
	opentext
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftrue .MagnetTrainToGoldenrod
	writetext SaffronMagnetTrainStationOfficerTrainIsntOperatingText
	waitbutton
	closetext
	end

.MagnetTrainToGoldenrod:
	writetext SaffronMagnetTrainStationOfficerAreYouComingOnBoardText
	yesorno
	iffalse .DecidedNotToRide
	checkitem PASS
	iffalse .PassNotInBag
	writetext SaffronMagnetTrainStationOfficerRightThisWayText
	waitbutton
	closetext
	applymovement SAFFRONMAGNETTRAINSTATION_OFFICER, SaffronMagnetTrainStationOfficerApproachTrainDoorMovement
	applymovement PLAYER, SaffronMagnetTrainStationPlayerApproachAndEnterTrainMovement
	setval TRUE
	special MagnetTrain
	warpcheck
	newloadmap MAPSETUP_TRAIN
	end

.PassNotInBag:
	writetext SaffronMagnetTrainStationOfficerYouDontHaveAPassText
	waitbutton
	closetext
	end

.DecidedNotToRide:
	writetext SaffronMagnetTrainStationOfficerHopeToSeeYouAgainText
	waitbutton
	closetext
	end

Script_ArriveFromGoldenrod:
	applymovement SAFFRONMAGNETTRAINSTATION_OFFICER, SaffronMagnetTrainStationOfficerApproachTrainDoorMovement
	applymovement PLAYER, SaffronMagnetTrainStationPlayerLeaveTrainAndEnterStationMovement
	applymovement SAFFRONMAGNETTRAINSTATION_OFFICER, SaffronMagnetTrainStationOfficerReturnToBoardingGateMovement
	opentext
	writetext SaffronMagnetTrainStationOfficerArrivedInSaffronText
	waitbutton
	closetext
	end

SaffronMagnetTrainStationGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_RETURNED_MACHINE_PART
	iftrue .ReturnedMachinePart
	writetext SaffronMagnetTrainStationGymGuideText
	waitbutton
	closetext
	end

.ReturnedMachinePart:
	writetext SaffronMagnetTrainStationGymGuideText_ReturnedMachinePart
	waitbutton
	closetext
	end

SaffronMagnetTrainStationTeacherScript:
	faceplayer
	opentext
	checkevent EVENT_RETURNED_MACHINE_PART
	iftrue .ReturnedMachinePart
	writetext SaffronMagnetTrainStationTeacherText
	waitbutton
	closetext
	end

.ReturnedMachinePart:
	writetext SaffronMagnetTrainStationTeacherText_ReturnedMachinePart
	waitbutton
	closetext
	end

SaffronMagnetTrainStationLassScript:
	faceplayer
	opentext
	checkevent EVENT_RETURNED_MACHINE_PART
	iftrue .ReturnedMachinePart
	writetext SaffronMagnetTrainStationLassText
	waitbutton
	closetext
	end

.ReturnedMachinePart:
	writetext SaffronMagnetTrainStationLassText_ReturnedMachinePart
	waitbutton
	closetext
	end

SaffronMagnetTrainStationOfficerApproachTrainDoorMovement:
	step UP
	step UP
	step RIGHT
	turn_head LEFT
	step_end

SaffronMagnetTrainStationOfficerReturnToBoardingGateMovement:
	step LEFT
	step DOWN
	step DOWN
	step_end

SaffronMagnetTrainStationPlayerApproachAndEnterTrainMovement:
	step UP
	step UP
	step UP
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

SaffronMagnetTrainStationPlayerLeaveTrainAndEnterStationMovement:
	step LEFT
	step LEFT
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	turn_head UP
	step_end

SaffronMagnetTrainStationOfficerTrainIsntOperatingText:
	text "ただいま　さぎょうちゅう　です"
	line "できるまで　おまちください"
	done

SaffronMagnetTrainStationOfficerAreYouComingOnBoardText:
	text "コガネ　いき"
	line "まもなく　しゅっぱつ　です"
	cont "おのりに　なられますか？"
	done

SaffronMagnetTrainStationOfficerRightThisWayText:
	text "じょうしゃけんを　かくにん　します！"

	para "はい！"
	line "こちらに　どうぞ！"
	done

SaffronMagnetTrainStationOfficerYouDontHaveAPassText:
	text "あっと　おきゃくさん"
	line "じょうしゃけんを　おもちでないですね"
	done

SaffronMagnetTrainStationOfficerHopeToSeeYouAgainText:
	text "また<NO>ごりようを"
	line "よろしく　おねがい　しまーす！"
	done

SaffronMagnetTrainStationOfficerArrivedInSaffronText:
	text "おつかれさま　でした"
	line "ヤマブキ　とうちゃくです"

	para "また<NO>ごりようを"
	line "よろしく　おねがい　しまーす！"
	done

SaffronMagnetTrainStationGymGuideText:
	text "リニア　モーター　カーは"
	line "でんきと　じしゃく<NO>ちからで"
	cont "はしる　ゆめ<NO>ちょうとっきゅう！"

	para "でも　でんき<GA>なければ"
	line "たんなる　てつ<NO>ハコ　だね<⋯>"
	done

	db "　<LINE>" ; unreferenced

SaffronMagnetTrainStationGymGuideText_ReturnedMachinePart:
	text "ふうー<⋯>"

	para "カントーと　ジョウトを"
	line "なんおうふく　したのかな？"
	done

	db "　<LINE>" ; unreferenced

SaffronMagnetTrainStationTeacherText:
	text "リニア<NO>でんきを　つくる"
	line "はつでんしょで"
	cont "じこ<GA>あった　らしいの"
	done

	db "　<LINE>" ; unreferenced

SaffronMagnetTrainStationTeacherText_ReturnedMachinePart:
	text "はつでんしょ<NO>じこ"
	line "たいしたこと　なくて　よかったわ"
	done

	db "　<LINE>" ; unreferenced

SaffronMagnetTrainStationLassText:
	text "はとでんしゃ　って　なーに？"
	line "どこに　あるの？　おかーさん"
	done

	db "　<LINE>" ; unreferenced

SaffronMagnetTrainStationLassText_ReturnedMachinePart:
	text "はとでんしょ<⋯>"
	line "はつでんしょ　だー"
	done

	db "　<LINE>" ; unreferenced

SaffronMagnetTrainStation_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  8, 17, SAFFRON_CITY, 6
	warp_event  9, 17, SAFFRON_CITY, 6
	warp_event  6,  5, GOLDENROD_MAGNET_TRAIN_STATION, 4
	warp_event 11,  5, GOLDENROD_MAGNET_TRAIN_STATION, 3

	def_coord_events
	coord_event 11,  6, SCENE_SAFFRONMAGNETTRAINSTATION_ARRIVE_FROM_GOLDENROD, Script_ArriveFromGoldenrod

	def_bg_events

	def_object_events
	object_event  9,  9, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SaffronMagnetTrainStationOfficerScript, -1
	object_event 10, 14, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SaffronMagnetTrainStationGymGuideScript, -1
	object_event  6, 11, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SaffronMagnetTrainStationTeacherScript, -1
	object_event  6, 10, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SaffronMagnetTrainStationLassScript, -1
