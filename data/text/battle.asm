;BattleText:: ; used only for BANK(BattleText)

BattleText_PlayerPickedUpPayDayMoney:
	text "<PLAYER><WA>@"
	text_decimal wPayDayMoney, 3, 6
	text "円"
	line "ひろった！"
	prompt

WildPokemonAppearedText:
	text "あ！　やせいの"
	line "@"
	text_ram wEnemyMonNickname
	text "<GA>とびだしてきた！"
	prompt

HookedPokemonAttackedText:
	text "つりあげた　@"
	text_ram wEnemyMonNickname
	text "が"
	line "とびかかってきた！"
	prompt

PokemonFellFromTreeText:
	text "ゆらした　きから　@"
	text_ram wEnemyMonNickname
	text "が"
	line "おちてきた！"
	prompt

WantsToBattleText::
	text "<ENEMY>が"
	line "しょうぶを　しかけてきた！"
	prompt

BattleText_WildFled:
	text "やせいの@"
	text_ram wEnemyMonNickname
	text "<WA>にげだした！"
	prompt

BattleText_EnemyFled:
	text "てきの@"
	text_ram wEnemyMonNickname
	text "<WA>にげだした！"
	prompt

HurtByPoisonText:
	text "<USER>は"
	line "どく<NO>ダメージを　うけている！"
	prompt

HurtByBurnText:
	text "<USER>は"
	line "やけど<NO>ダメージを　うけている！"
	prompt

LeechSeedSapsText:
	text "やどりぎ<GA><USER>の"
	line "たいりょくを　うばう！"
	prompt

HasANightmareText:
	text "<USER>は"
	line "あくむに　うなされている！"
	prompt

HurtByCurseText:
	text "<USER>は"
	line "のろわれている！"
	prompt

SandstormHitsText:
	text "すなあらし<GA><USER>を"
	line "おそう！"
	prompt

PerishCountText:
	text "<USER><NO>ほろびの"
	line "カウント<GA>@"
	text_decimal wTextDecimalByte, 1, 1
	text "になった！"
	prompt

BattleText_TargetRecoveredWithItem:
	text "<TARGET>は"
	line "@"
	text_ram wStringBuffer1
	text "で　すこし　かいふく"
	prompt

BattleText_UserRecoveredPPUsing:
	text "<USER>は"
	line "@"
	text_ram wStringBuffer1
	text "で　ピーピーかいふく"
	prompt

BattleText_TargetWasHitByFutureSight:
	text "<TARGET><WA>みらいよちの"
	line "こうげきを　うけた！"
	prompt

BattleText_SafeguardFaded:
	text "<USER>を　つつんでいた"
	line "しんぴ<NO>ベールが　なくなった！"
	prompt

BattleText_MonsLightScreenFell:
	text "<USER><NO>ひかりのかべの"
	line "こうか<GA>きれた！"
	prompt

BattleText_MonsReflectFaded:
	text "<USER><NO>リフレクターの"
	line "こうか<GA>きれた！"
	prompt

BattleText_RainContinuesToFall:
	text "あめ<GA>ふりつづいている"
	prompt

BattleText_TheSunlightIsStrong:
	text "ひざし<GA>つよい"
	prompt

BattleText_TheSandstormRages:
	text "すなあらし<GA>ふきあれる"
	prompt

BattleText_TheRainStopped:
	text "あめ<GA>ふりやんだ！"
	prompt

BattleText_TheSunlightFaded:
	text "ひざし<GA>よわくなった！"
	prompt

BattleText_TheSandstormSubsided:
	text "すなあらし<GA>おさまった！"
	prompt

BattleText_EnemyMonFainted:
	text "てき<NO>@"
	text_ram wEnemyMonNickname
	text "<WA>たおれた！"
	prompt

GotMoneyForWinningText:
	text "<PLAYER><WA>しょうきんとして"
	line "@"
	text_decimal wBattleReward, 3, 6
	text "円　てにいれた！"
	prompt

BattleText_EnemyWasDefeated:
	text "<ENEMY>"
	line "と<NO>しょうぶに　かった！"
	prompt

TiedAgainstText:
	text "<ENEMY>"
	line "と<NO>しょうぶに　ひきわけた！"
	prompt

SentSomeToMomText:
	text "<PLAYER><WA>しょうきんとして"
	line "@"
	text_decimal wBattleReward, 3, 6
	text "円　てにいれた！"
	cont "おかあさんに　すこし　おくった！"
	prompt

SentHalfToMomText:
	text "おかあさんに　はんぶん　おくった！"
	prompt

SentAllToMomText:
	text "おかあさんに　ぜんぶ　おくった！"
	prompt

UnusedRivalLossText: ; unreferenced
	text "<RIVAL>『あれー？"
	line "おまえ<NO>#に"
	cont "すりゃあ　よかったのかなあ？"
	prompt

BattleText_MonFainted:
	text_ram wBattleMonNickname
	text "<WA>たおれた！"
	prompt

BattleText_UseNextMon:
	text "つぎ<NO>#をつかいますか？"
	done

UnusedRivalWinText: ; unreferenced
	text "<RIVAL>『やった！"
	line "いい#　えらんだかも！"
	prompt

LostAgainstText:
	text "<ENEMY>との"
	line "しょうぶに　まけた！"
	prompt

BattleText_EnemyIsAboutToUseWillPlayerChangeMon:
	text "<ENEMY>は"
	line "@"
	text_ram wEnemyMonNickname
	text "を　くりだそうと　している"

	para "<PLAYER>も　#を"
	line "いれかえますか？"
	done

BattleText_EnemySentOut:
	text "<ENEMY>は"
	line "@"
	text_ram wEnemyMonNickname
	text "を　くりだした！"
	done

BattleText_TheresNoWillToBattle:
	text "たたかう　きりょく<GA>ない！"
	prompt

BattleText_AnEGGCantBattle:
	text "タマゴ<WA>たたかえない！"
	prompt

BattleText_CantEscape2:
	text "にげられない！"
	prompt

BattleText_TheresNoEscapeFromTrainerBattle:
	text "ダメだ！"
	line "しょうぶ<NO>さいちゅうに"
	cont "あいてに　せなか<WA>みせられない！"
	prompt

BattleText_GotAwaySafely:
	text "うまく　にげきれた！"
	prompt

BattleText_UserFledUsingAStringBuffer1:
	text "<USER><WA>もっていた"
	line "@"
	text_ram wStringBuffer1
	text "を　つかって　にげた"
	prompt

BattleText_CantEscape:
	text "にげること<GA>できない！"
	prompt

BattleText_UserHurtBySpikes:
	text "<USER><WA>まきびしの"
	line "ダメージを　うけた！"
	prompt

RecoveredUsingText:
	text "<TARGET><WA>もっていた"
	line "@"
	text_ram wStringBuffer1
	text "で　かいふくした！"
	prompt

BattleText_UsersStringBuffer1Activated:
	text "<USER><GA>もっていた"
	line "@"
	text_ram wStringBuffer1
	text "<GA>さどうした！"
	prompt

BattleText_ItemsCantBeUsedHere:
	text "ここで<WA>どうぐを"
	line "つかうこと<WA>できません"
	prompt

BattleText_MonIsAlreadyOut:
	text_ram wBattleMonNickname
	text "はもうでています"
	prompt

BattleText_MonCantBeRecalled:
	text_ram wBattleMonNickname
	text "を　もどすことが"
	line "できない！"
	prompt

BattleText_TheresNoPPLeftForThisMove:
	text "わざ<NO>のこりポイントが　ない！"
	prompt

BattleText_TheMoveIsDisabled:
	text "わざを　ふうじられている！"
	prompt

BattleText_MonHasNoMovesLeft:
	text_ram wBattleMonNickname
	text "<WA>だすこと<NO>できる"
	line "わざ<GA>ない！"
	done

BattleText_TargetsEncoreEnded:
	text "<TARGET>の"
	line "アンコールじょうたいが　とけた！"
	prompt

BattleText_StringBuffer1GrewToLevel:
	text_ram wStringBuffer1
	text "は"
	line "レベル@"
	text_decimal wCurPartyLevel, 1, 3
	text "　に　あがった！@"
	sound_dex_fanfare_50_79
	text_end

BattleText_WildMonIsEating:
	text "やせいの@"
	text_ram wEnemyMonNickname
	text "は"
	line "エサを　たべてる！"
	prompt

BattleText_WildMonIsAngry:
	text "やせいの@"
	text_ram wEnemyMonNickname
	text "は"
	line "おこってる！"
	prompt

FastAsleepText:
	text "<USER>は"
	line "ぐうぐう　ねむっている"
	prompt

WokeUpText:
	text "<USER><WA>めをさました！"
	prompt

FrozenSolidText:
	text "<USER>は"
	line "こおって　しまって　うごかない！"
	prompt

FlinchedText:
	text "<USER><WA>ひるんだ！"
	prompt

MustRechargeText:
	text "こうげき<NO>はんどうで"
	line "<USER><WA>うごけない！"
	prompt

DisabledNoMoreText:
	text "<USER>の"
	line "かなしばり<GA>とけた！"
	prompt

IsConfusedText:
	text "<USER>は"
	line "こんらんしている！"
	prompt

HurtItselfText:
	text "わけも　わからず"
	line "じぶんを　こうげきした！"
	prompt

ConfusedNoMoreText:
	text "<USER>の"
	line "こんらん<GA>とけた！"
	prompt

BecameConfusedText:
	text "<TARGET>は"
	line "こんらんした！"
	prompt

BattleText_ItemHealedConfusion:
	text "<TARGET><WA>@"
	text_ram wStringBuffer1
	text "で"
	line "こんらんを　なおした！"
	prompt

AlreadyConfusedText:
	text "<TARGET>は"
	line "すでに　こんらん　している"
	prompt

BattleText_UsersHurtByStringBuffer1:
	text "<USER><WA>@"
	text_ram wStringBuffer1
	text "の"
	line "ダメージを　うけている"
	prompt

BattleText_UserWasReleasedFromStringBuffer1:
	text "<USER>は"
	line "@"
	text_ram wStringBuffer1
	text "から　かいほうされた！"
	prompt

UsedBindText:
	text "<TARGET><WA><USER>に"
	line "しめつけられた！"
	prompt

WasTrappedText:
	text "<TARGET><WA>うず<NO>なかに"
	line "とじこめられた！"
	prompt

WrappedByText:
	text "<TARGET><WA><USER>に"
	line "まきつかれた！"
	prompt

ClampedByText:
	text "<TARGET><WA><USER>の"
	line "からに　はさまれた！"
	prompt

StoringEnergyText:
	text "<USER><WA>がまんしている"
	prompt

UnleashedEnergyText:
	text "<USER>の"
	line "がまん<GA>とかれた！"
	prompt

HungOnText:
	text "<TARGET>は"
	line "@"
	text_ram wStringBuffer1
	text "で　もちこたえた！"
	prompt

EnduredText:
	text "<TARGET><WA>あいての"
	line "こうげきを　こらえた！"
	prompt

InLoveWithText:
	text "<USER>は"
	line "<TARGET>に　メロメロだ！"
	prompt

InfatuationText:
	text "<USER><WA>メロメロで"
	line "わざ<GA>だせなかった！"
	prompt

DisabledMoveText:
	text "<USER><WA>かなしばりで"
	line "@"
	text_ram wStringBuffer1
	text "がだせない！"
	prompt

LoafingAroundText:
	text_ram wBattleMonNickname
	text "<WA>なまけている"
	prompt

BeganToNapText:
	text_ram wBattleMonNickname
	text "<WA>ひるねをはじめた！"
	prompt

WontObeyText:
	text_ram wBattleMonNickname
	text "<WA>いうことを　きかない"
	prompt

TurnedAwayText:
	text_ram wBattleMonNickname
	text "<WA>そっぽを　むいた"
	prompt

IgnoredOrdersText:
	text_ram wBattleMonNickname
	text "<WA>しらんぷりをした"
	prompt

NoPPLeftText:
	text "しかし　わざ<NO>ポイントが"
	line "なかった！"
	prompt

WentToSleepText:
	text "<USER>は"
	line "ねむりはじめた！"
	done

RestedText:
	text "<USER><WA>けんこうになって"
	line "ねむりはじめた！"
	done

RegainedHealthText:
	text "<USER><WA>たいりょくを"
	line "かいふくした！"
	prompt

HoweverMissedText:
	text "しかし　<USER>の"
	line "こうげき<WA>はずれた！"
	prompt

CrashedText:
	text "いきおい　あまって"
	line "<USER>は"
	cont "じめんに　ぶつかった！"
	prompt

UnaffectedText:
	text "<TARGET>には"
	line "ぜんぜんきいてない！"
	prompt

DoesntAffectText:
	text "<TARGET>には"
	line "こうか<GA>ない　みたいだ<⋯>"
	prompt

CriticalHitText:
	text "きゅうしょに　あたった！"
	prompt

OneHitKOText:
	text "いちげき　ひっさつ！"
	prompt

SuperEffectiveText:
	text "こうか<WA>ばつぐんだ！"
	prompt

NotVeryEffectiveText:
	text "こうか<WA>いまひとつ<NO>ようだ"
	prompt

TookDownWithItText:
	text "<TARGET><WA><USER>を"
	line "みちづれに　した！"
	prompt

RageBuildingText:
	text "<USER><NO>いかりの"
	line "ボルテージ<GA>あがっていく！"
	prompt

GotAnEncoreText:
	text "<TARGET>は"
	line "アンコールを　うけた！"
	prompt

SharedPainText:
	text "おたがい<NO>たいりょくを"
	line "わかちあった！"
	prompt

TookAimText:
	text "<USER><WA><TARGET>に"
	line "ねらいを　さだめた！"
	prompt

SketchedText:
	text "<USER>は"
	line "@"
	text_ram wStringBuffer1
	text "を　スケッチした！"
	prompt

DestinyBondEffectText:
	text "<USER><WA>あいてを"
	line "みちづれに　しようとしている"
	prompt

SpiteEffectText:
	text "<TARGET>の"
	line "@"
	text_ram wStringBuffer1
	text "を　@"
	text_decimal wTextDecimalByte, 1, 1
	text "けずった！"
	prompt

BellChimedText:
	text "すずのね<GA>ひびきわたった！"
	line ""
	prompt

FellAsleepText:
	text "<TARGET>は"
	line "ねむってしまった！"
	prompt

AlreadyAsleepText:
	text "<TARGET><WA>すでに"
	line "ねむっている"
	prompt

WasPoisonedText:
	text "<TARGET><WA>どくをあびた！"
	prompt

BadlyPoisonedText:
	text "<TARGET>は"
	line "もうどくをあびた！"
	prompt

AlreadyPoisonedText:
	text "<TARGET><WA>すでに"
	line "どくを　あびている"
	prompt

SuckedHealthText:
	text "<TARGET>から"
	line "たいりょくを　すいとった！"
	prompt

DreamEatenText:
	text "<TARGET>の"
	line "ゆめを　くった！"
	prompt

WasBurnedText:
	text "<TARGET>は"
	line "やけどをおった！"
	prompt

DefrostedOpponentText:
	text "<TARGET>の"
	line "こおり<GA>とけた！"
	prompt

WasFrozenText:
	text "<TARGET>は"
	line "こおりづけになった！"
	prompt

WontRiseAnymoreText:
	text "<USER>の"
	line "@"
	text_ram wStringBuffer2
	text "<WA>もうあがらない！"
	prompt

WontDropAnymoreText:
	text "<TARGET>の"
	line "@"
	text_ram wStringBuffer2
	text "<WA>もうさがらない！"
	prompt

FledFromBattleText::
	text "<USER><WA>せんとうから"
	line "りだつした！"
	prompt

FledInFearText:
	text "<TARGET><WA>おじけづいて"
	line "にげだした！"
	prompt

BlownAwayText:
	text "<TARGET>は"
	line "ふきとばされた！"
	prompt

PlayerHitTimesText:
	text_decimal wPlayerDamageTaken, 1, 1
	text "かい　あたった！"
	prompt

EnemyHitTimesText:
	text_decimal wEnemyDamageTaken, 1, 1
	text "かい　あたった！"
	prompt

MistText:
	text "<USER>は"
	line "しろい　きりに　つつまれた！"
	prompt

GettingPumpedText:
	text_pause
	text "<USER>は"
	line "はりきっている！"
	prompt

RecoilText:
	text "<USER><WA>こうげきの"
	line "はんどうを　うけた！"
	prompt

MadeSubstituteText:
	text "<USER>の"
	line "ぶんしん<GA>あらわれた"
	prompt

HasSubstituteText:
	text "しかし　<USER>の"
	line "みがわり<WA>すでに　でていた！"
	prompt

TooWeakSubText:
	text "しかし　ぶんしんを　だすには"
	line "たいりょく<GA>たりなかった！"
	prompt

SubTookDamageText:
	text "<TARGET>に　かわって"
	line "ぶんしん<GA>こうげきを　うけた！"
	prompt

SubFadedText:
	text "<TARGET><NO>ぶんしんは"
	line "きえてしまった<⋯>"
	prompt

MimicLearnedMoveText:
	text "<USER>は"
	line "@"
	text_ram wStringBuffer1
	text "を　おぼえた！"
	prompt

WasSeededText:
	text "<TARGET>に"
	line "たねを　うえつけた！"
	prompt

EvadedText:
	text "<TARGET>は"
	line "こうげきを　かわした！"
	prompt

WasDisabledText:
	text "<TARGET>の"
	line "@"
	text_ram wStringBuffer1
	text "を　ふうじこめた！"
	prompt

CoinsScatteredText:
	text "こばん<GA>あたりに　ちらばった！"
	prompt

TransformedTypeText:
	text "<USER>は"
	line "@"
	text_ram wStringBuffer1
	text "タイプに　なった！"
	prompt

EliminatedStatsText:
	text "すべて<NO>ステータスが"
	line "もとに　もどった！"
	prompt

TransformedText:
	text "<USER>は"
	line "@"
	text_ram wStringBuffer1
	text "に　へんしんした！"
	prompt

LightScreenEffectText:
	text "<USER><WA>ひかりのかべで"
	line "とくしゅこうげきに　つよくなった！"
	prompt

ReflectEffectText:
	text "<USER><WA>リフレクターで"
	line "だげきこうげきに　つよくなった！"
	prompt

NothingHappenedText:
	text "しかし　なにもおこらない"
	prompt

ButItFailedText:
	text "しかし　うまく　きまらなかった！"
	prompt

ButDidntAffectText:
	text "しかし　<TARGET>には"
	line "きかなかった！"
	prompt

HPIsFullText:
	text "しかし　<USER>の"
	line "たいりょく<WA>まんたんだ！"
	prompt

DraggedOutText:
	text "<USER><GA>せんとうに"
	line "ひきずりだされた！"
	prompt

ParalyzedText:
	text "<TARGET><WA>まひして"
	line "わざ<GA>でにくくなった！"
	prompt

FullyParalyzedText:
	text "<USER>は"
	line "からだ<GA>しびれて　うごけない"
	prompt

AlreadyParalyzedText:
	text "<TARGET><WA>すでに"
	line "まひしている"
	prompt

ProtectedByText:
	text "<TARGET><WA>"
	line "@"
	text_ram wStringBuffer1
	text "で　まもられてる！"
	prompt

MirrorMoveFailedText:
	text "しかし　オウムがえしは"
	next "しっぱいにおわった！"
	prompt

StoleText:
	text "<USER><WA><TARGET>から"
	line "@"
	text_ram wStringBuffer1
	text "を　うばいとった！"
	prompt

CantEscapeNowText:
	text "<TARGET>は"
	line "もう　にげられない！"
	prompt

StartedNightmareText:
	text "<TARGET>は"
	line "あくむを　みはじめた！"
	prompt

WasDefrostedText:
	text "<USER>の"
	line "こおり<GA>とけた！"
	prompt

PutACurseText:
	text "<USER>は"
	line "じぶん<NO>たいりょくを　けずって"

	para "<TARGET>に"
	line "のろいを　かけた！"
	prompt

ProtectedItselfText:
	text "<USER>は"
	line "まもり<NO>たいせいに　はいった！"
	prompt

ProtectingItselfText:
	text "<TARGET><GA>まもっているので"
	line "こうげき<GA>きかなかった！"
	prompt

SpikesText:
	text "<TARGET><NO>あしもとに"
	line "まきびし<GA>ちらばった！"
	prompt

IdentifiedText:
	text "<USER><WA><TARGET>の"
	line "しょうたいを　みやぶった！"
	prompt

StartPerishText:
	text "おたがいの#は"
	line "３ターンごに　ほろびてしまう！"
	prompt

SandstormBrewedText:
	text "すなあらし<GA>ふきはじめた！"
	prompt

BracedItselfText:
	text "<USER><WA>こらえる"
	line "たいせいに　はいった！"
	prompt

FellInLoveText:
	text "<TARGET>は"
	line "メロメロに　なった！"
	prompt

CoveredByVeilText:
	text "<USER>は"
	line "しんぴのベールに　つつまれた！"
	prompt

SafeguardProtectText:
	text "<TARGET>は"
	line "しんぴのベールに　まもられている！"
	prompt

MagnitudeText:
	text "マグニチュード@"
	text_decimal wTextDecimalByte, 1, 1
	text "！！"
	prompt

ReleasedByText:
	text "<USER><WA><TARGET>の"
	line "こうげきから　かいほうされた！"
	prompt

DownpourText:
	text "おおあめに　なった！"
	prompt

SunGotBrightText:
	text "ひざし<GA>つよくなった！"
	prompt

BellyDrumText:
	text "<USER><WA>たいりょくを"
	line "けずって　パワーぜんかいに　なった！"
	prompt

CopiedStatsText:
	text "<USER><WA><TARGET>の"
	line "ほじょこうかを　コピーした！"
	prompt

ForesawAttackText:
	text "<USER><WA>みらいに"
	line "こうげきを　よちした！"
	prompt

BeatUpAttackText:
	text_ram wStringBuffer1
	text "<NO>こうげき！"
	done

PresentFailedText:
	text "<TARGET><WA>プレゼントを"
	line "うけとれ　なかった！"
	prompt
