	object_const_def
	const ROUTE24_ROCKET

Route24_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerGruntM31:
	trainer GRUNTM, GRUNTM_31, EVENT_BEAT_ROCKET_GRUNTM_31, GruntM31SeenText, GruntM31BeatenText, 0, .Script

.Script:
	opentext
	writetext GruntM31AfterBattleText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear ROUTE24_ROCKET
	pause 15
	special FadeInFromBlack
	end

GruntM31SeenText:
	text "ヘーイ　キッド！"
	line "<WATASHI>　<ROCKET>　メンバーね！"

	para "いこく<NO>カントリーから　カミング"
	line "ナンバーワン　<TRAINER>よ！"

	para "<WATASHI>　ひとりで　シンキング"
	line "ストップ　ザ　エネルギーで"
	cont "ピープル　おどろき　もものき！"
	cont "パニックに　なるね！"

	para "マイ　オペレーション"
	line "ユーに　おしえる　できませーん！"

	para "しかーし！"
	line "ユー　<WATASHI>に　ウイン　できたなら"
	cont "<WATASHI>　おとこらしく"
	cont "<WATASHI><NO>シークレット"
	cont "オンリー　ユーに　おしえまーす！"

	para "ヘイ！　キッド！"
	line "レッツ　バトル　ビギンよ！"
	done

GruntM31BeatenText:
	text "オー　ノー！"
	line "キャント　ビリーブ！"

	para "ユー<WA>ブルーベリー　ストロベリー！"
	line "<⋯>ソーリー　ミステイク！"
	cont "ユー<WA>ベリー　ストロング！"
	cont "ティース　キャント　スタンダップ！"
	cont "は<GA>たちませーん！"
	done

GruntM31AfterBattleText:
	text "わかりました<⋯>"
	line "マイ　シークレット　おしえまーす"

	para "マシンのぶひん　ぬすんで　かくした"
	line "イン　ザ　ジム　オブ　ハナダ！"

	para "みずのなか　ルック　フォー　すれば"
	line "ユー<WA>きっと　みつけるでしょう"
	cont "ジャスト　センター　あたり　でーす！"

	para "しかーし！"
	line "ドント　フォーゲット！"

	para "<ROCKET>　ユーを　かならず"
	line "たおしてごらんにいれまーす！"
	cont "ジョウト<NO>マイ　フレンド"
	cont "みんな　ここに　やってきまーす！"

	para "<⋯>　<⋯>　<⋯>"
	line "<⋯>　<⋯>　<⋯>"
	cont "フォワット？"
	cont "<ROCKET>　ブロークン？"
	cont "きえて　なくなった　ですかー？"

	para "オー！　ノー！"
	line "<WATASHI>　これから"
	cont "どーすれば　いい　ですかー！？"
	done

Route24_MapEvents:
	db 0, 0 ; filler

	def_warp_events

	def_coord_events

	def_bg_events

	def_object_events
	object_event  8,  7, SPRITE_ROCKET, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 0, TrainerGruntM31, EVENT_ROUTE_24_ROCKET
