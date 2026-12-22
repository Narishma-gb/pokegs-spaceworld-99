NurseMornText:
	text "おはよう　ございます！"
	line "#　センター　です！"
	done

NurseDayText:
	text "こんにちは！"
	line "#　センター　です！"
	done

NurseNiteText:
	text "おそくまで　おつかれさまです！"
	line "#　センター　です！"
	done

NurseAskHealText:
	text "ここで<WA>#の"
	line "たいりょく　かいふくを　します！"

	para "あなた<NO>#を"
	line "やすませて　あげますか？"
	done

NurseTakePokemonText:
	text "それでは"
	line "あずからせて　いただきます！"
	done

NurseReturnPokemonText:
	text "おまちどうさま！"

	para "おあずかり　した　#は"
	line "みんな　げんきに　なりましたよ！"
	done

NurseGoodbyeText:
	text "またの"
	line "ごりようを　おまち　してます！"
	done

; not used
	text "またの"
	line "ごりようを　おまち　してます！"
	done

NursePokerusText:
	text "あのう<⋯>"

	para "おあずかり　した　#　なんだか"
	line "とくしゅな　じょうたい<NO>ようです"

	para "どなたか　はかせに　きかないと"
	line "#　センターでは"
	cont "これいじょう<NO>こと<WA>わかりません"
	done

DifficultBookshelfText:
	text "むずかしい　ほんで　いっぱいだ！"
	done

PictureBookshelfText:
	text "#えほん<GA>そろってる！"
	done

MagazineBookshelfText:
	text "#ざっし<GA>ならんでる！"

	para "<⋯>#のとも　"
	line "<⋯>#　てちょう"
	cont "<⋯>#　グラフ"
	done

TeamRocketOathText:
	text "<ROCKET><NO>こころえ"

	para "#を　うばって　かねもうけ！"
	line "#を　つかって　かねもうけ！"

	para "すべて<NO>#は"
	line "<ROCKET><NO>ために！"
	done

IncenseBurnerText:
	text "ぶつだん　だ<⋯>"
	line "うーん　おせんこう<NO>におい"
	done

MerchandiseShelfText:
	text "#　グッズが"
	line "たくさん　そろってる！"
	done

LookTownMapText:
	text "タウンマップだ！"
	done

WindowText:
	text "ぴかぴか<NO>まどガラス！"
	line "じぶん<NO>かお<GA>うつってる！"
	done

TVText:
	text "テレビだ！"
	done

HomepageText:
	text "#ジャーナル　ホームページ"
	line "<⋯>うーん　ないよう<GA>かわってない"
	done

; not used
	text "こちら　#　レイディオ！"
	line "リクエスト　うけつけちゅう！"
	done

TrashCanText:
	text "なか<WA>からっぽ<⋯>"
	done

; not used
	text "おおきな　いわ　だけど<⋯>"
	line "#<NO>わざで　おせるかも？"
	done

; not used
	text "かたそうな　いわ　だけど<⋯>"
	line "#<NO>わざで　こわせるかも？"
	done

PokecenterSignText:
	text "#<NO>たいりょく　かいふく！"
	line "#センター"
	done

MartSignText:
	text "#　グッズ<NO>ことなら"
	line "フレンドリィショップ"
	done

ContestResults_ReadyToJudgeText:
	text "みなさん<GA>つかまえた"
	line "#<NO>しんさを　いたします！"

	para "<⋯>　<⋯>　<⋯>"
	line "<⋯>　<⋯>　<⋯>"

	para "けっか　はっぴょうー！！"
	line "じゃじゃじゃーん！！"
	done

AskNumber1MText:
	text "ところで　つよいね　きみ！"
	line "よかったら　でんわばんごう"
	cont "おしえて　くれない？"

	para "また　しょうぶ　したくなったら"
	line "でんわ　するから"
	done

AskNumber2MText:
	text "でんわばんごう"
	line "とうろく　するかい？"
	done

RegisteredNumberMText:
	text "<PLAYER><WA>@"
	text_ram wStringBuffer3
	text "の"
	line "でんわばんごうを　とうろく　した！"
	done

NumberAcceptedMText:
	text "なにか　あったら"
	line "でんわ　するからね"
	done

NumberDeclinedMText:
	text "ま　いいか⋯"
	line "とうろく　したく　なったら"
	cont "また　はなしかけてよ！"
	done

PhoneFullMText:
	text "って　きみ<NO>でんわ"
	line "いっぱいで　とうろく　できないな！"
	done

RematchMText:
	text "まってたよ！"
	line "それじゃあ　しょうぶ　しようか！"
	done

AskNumber1FText:
	text "ところで　#　つよいわね！"
	line "よかったら"
	cont "でんわばんごう　おしえて？"

	para "また　しょうぶ　したくなったら"
	line "でんわ　するから"
	done

AskNumber2FText:
	text "でんわばんごう"
	line "とうろく　するの？"
	done

RegisteredNumberFText:
	text "<PLAYER><WA>@"
	text_ram wStringBuffer3
	text "の"
	line "でんわばんごうを　とうろく　した！"
	done

NumberAcceptedFText:
	text "なにか　あったら"
	line "でんわ　するね！"
	done

NumberDeclinedFText:
	text "そう？　とうろく　したくなったら"
	line "また　はなしかけてね"
	done

PhoneFullFText:
	text "って　きみ<NO>でんわ"
	line "いっぱいで　とうろく　できないわ！"
	done

RematchFText:
	text "まってたわ"
	line "それじゃあ　しょうぶ　しましょう！"
	done

ContestResults_PlayerWonAPrizeText:
	text "@"
	text_ram wStringBuffer3
	text "い<NO><PLAYER>さんには"
	line "@"
	text_ram wStringBuffer4
	text "を　さしあげます"
	done

ReceivedItemText:
	text "<PLAYER>は"
	line "@"
	text_ram wStringBuffer4
	text "を　もらった！"
	done

ContestResults_JoinUsNextTimeText:
	text "つぎ<NO>たいかいも"
	line "がんばって　くださいね"
	done

ContestResults_ConsolationPrizeText:
	text "おしくも"
	line "にゅうしょう　できなかった"
	cont "ひとに<WA>きのみを　さしあげます"
	done

ContestResults_DidNotWinText:
	text "つぎ<NO>たいかいは"
	line "がんばって　くださいね"
	done

ContestResults_ReturnPartyText:
	text "あずかった　#は"
	line "おかえししますね"
	done

ContestResults_PartyFullText:
	text "てもちが　いっぱいなので"
	line "ボックスに　てんそうされた"
	done

GymStatue_CityGymText:
	text "@"
	text_ram wStringBuffer3
	text "　#ジム"
	done

GymStatue_WinningTrainersText:
	text "@"
	text_ram wStringBuffer4
	text "　にんてい　<TRAINER>！"
	line "<PLAYER>"
	done

CoinVendor_WelcomeText:
	text "いらっしゃい！"
	line "ゲーム　コーナーだよ！"
	done

CoinVendor_NoCoinCaseText:
	text "ゲームよう　コイン　ですか？"

	para "あれ？　コインを　いれる"
	line "コインケース<GA>ないよ！"
	done

CoinVendor_IntroText:
	text "ゲームよう　コイン　ですか？"

	para "５０まい　１０００円に　なります！"
	line "コインを　かいますか？"
	done

CoinVendor_Buy50CoinsText:
	text "はい！　まいど　ありがと！"
	line "コイン　５０まい　どうぞ！"
	done

CoinVendor_Buy500CoinsText:
	text "はい！　まいど　ありがと！"
	line "コイン　５００まい　どうぞ！"
	done

CoinVendor_NotEnoughMoneyText:
	text "おかね　たりないよ！"
	done

CoinVendor_CoinCaseFullText:
	text "おっと<⋯>！"
	line "コインケース<GA>まんたん　だよ！"
	done

CoinVendor_CancelText:
	text "<⋯>　いりませんか！"
	line "それで<WA>また　きてね！"
	done

BugContestPrizeNoRoomText:
	text "おや？"
	line "にもつ<GA>いっぱい<NO>ようですね⋯"

	para "きょういっぱい　なら"
	line "とりおきして　おきますので"
	cont "にもつを　せいりして　きてください"
	done
