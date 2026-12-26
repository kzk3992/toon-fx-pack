# トゥーン調エフェクト素材集

119種（1〜64は『牛にひかれて善光寺』用に作ったもの、65〜119はどのゲームでも使えるもの）。平らな色を2〜3段、輪郭はくっきり、黒い縁取りなし。形はすべてシェーダーの計算で描くので、画像も外部素材も使っていない。画面全体が点滅するものはない。

ライセンスはCC0 1.0（`LICENSE` 参照）。クレジット表記も不要で、個人・商用を問わず自由に使える。

配布元：Mika Spark Studio（https://mikaspark.com/）

## Godotで使う（4.8で確認）

`addons/toon_fx/` を自分のプロジェクトの同じ場所に写す。

```gdscript
ToonFxPack.burst(self, "explosion", place)               # 1回だけ。終わると自分で消える
ToonFxPack.burst(self, "slash", hand, 1.2, 90.0)          # 大きさと向き（北、つまり-Zを0度とする時計回り）
ToonFxPack.on(hero, "poison", 0.0, 5.0)                   # 人について動く。5秒で終わる

var aura := ToonFxPack.new("barrier")                     # 続くもの
hero.add_child(aura)
aura.play()
aura.stop()

ToonFxPack.place_light = Color(0.6, 0.6, 0.8)             # 場所の明るさに合わせる（光るものは変わらない）
```

大きさは背の高さ120cmの人に合わせてある。`demo/demo.tscn` を開いて実行すると全部見られる（左右キーで選ぶ、Spaceでもう一度）。

## ほかのエンジンで使う

`sheets/` の透明なPNG（65〜119）を使う。1枚に8×8の64こま、左上から右へ。1こまは256ピクセル。1秒あたりのこま数は `sheets/sheets.json` の `pictures_a_second`。続くものは4秒ぶんで、つなぎ目は少し飛ぶ。

## 増やす・直す

`toon_fx_more_book.gd` に1件書き足す。使える言葉は `toon_fx_town_book.gd` の先頭にある。

| したいこと | コマンド |
|---|---|
| 検査 | 下記の注記参照 |

※ 検査の前に一度だけ `godot_console --headless --import --path .` を実行して `.godot/` を作ってから、`godot_console --headless --fixed-fps 60 --path . --script res://tests/effects_test.gd` を実行する（展開直後に検査だけを実行すると `Could not find base class "Checks"` になる。エディタでプロジェクトを開いた場合は自動で作られる）
| 動画のこまを撮る | `godot_console --path . --resolution 960x540 --script res://demo/film.gd -- --out=<フォルダ> --from=65` |
| 連番画像を書き出す | `godot_console --path . --script res://demo/sheets.gd -- --out=<フォルダ> --from=65` |

## 一覧

| 番号 | id | 名前 | 種類 | 続く |
|---|---|---|---|---|
| 65 | `fire_burst` | 火の玉がはじける | 炎 |  |
| 66 | `explosion` | 大ばくはつ | 炎 |  |
| 67 | `fire_pillar` | 火ばしら | 炎 |  |
| 68 | `campfire` | たき火 | 炎 | ○ |
| 69 | `embers` | 舞いあがる火の粉 | 炎 | ○ |
| 70 | `water_column` | ふき上がる水 | 水と氷 |  |
| 71 | `bubbles` | シャボン玉 | 水と氷 | ○ |
| 72 | `ripples` | 水面の波紋 | 水と氷 |  |
| 73 | `ice_spikes` | つき出す氷 | 水と氷 |  |
| 74 | `ice_break` | 氷がくだける | 水と氷 |  |
| 75 | `snowfall` | ゆき | 水と氷 | ○ |
| 76 | `bolt` | 落雷 | 雷・風・土 |  |
| 77 | `spark_hit` | 電気がはじける | 雷・風・土 |  |
| 78 | `static_charge` | びりびり帯電 | 雷・風・土 | ○ |
| 79 | `tornado` | たつまき | 雷・風・土 | ○ |
| 80 | `rock_burst` | 岩がはじける | 雷・風・土 |  |
| 81 | `ground_crack` | 地割れ | 雷・風・土 |  |
| 82 | `slash` | ひと振り | 斬る・当てる |  |
| 83 | `slash_cross` | 十字斬り | 斬る・当てる |  |
| 84 | `slash_spin` | 回転斬り | 斬る・当てる |  |
| 85 | `thrust` | 突き | 斬る・当てる |  |
| 86 | `hit_light` | 軽くヒット | 斬る・当てる |  |
| 87 | `hit_heavy` | 重くヒット | 斬る・当てる |  |
| 88 | `guard` | たてで受ける | 斬る・当てる |  |
| 89 | `parry` | はじき返す | 斬る・当てる |  |
| 90 | `magic_circle` | 魔法陣 | 魔法 | ○ |
| 91 | `summon` | よび出す | 魔法 |  |
| 92 | `heal` | 回復 | 魔法 |  |
| 93 | `barrier` | まもりの結界 | 魔法 | ○ |
| 94 | `curse` | のろい | 魔法 | ○ |
| 95 | `charge_up` | 力をためる | 魔法 | ○ |
| 96 | `teleport` | しゅんかん移動 | 魔法 |  |
| 97 | `time_stop` | 時間を止める | 魔法 |  |
| 98 | `power_up` | 力があがる | 体の状態 |  |
| 99 | `speed_up` | 速さがあがる | 体の状態 |  |
| 100 | `poison` | どく | 体の状態 | ○ |
| 101 | `stun` | 目がまわる | 体の状態 | ○ |
| 102 | `burning` | もえている | 体の状態 | ○ |
| 103 | `frozen` | こおりつく | 体の状態 |  |
| 104 | `coins` | コインがとび出す | ごほうび |  |
| 105 | `gem_get` | 宝石を手に入れた | ごほうび |  |
| 106 | `chest_open` | 宝箱がひらく | ごほうび |  |
| 107 | `key_get` | かぎを手に入れた | ごほうび |  |
| 108 | `crown` | 一等賞のかんむり | ごほうび |  |
| 109 | `jet` | ジェット噴射 | 機械とSF | ○ |
| 110 | `portal` | ポータル | 機械とSF | ○ |
| 111 | `scan` | スキャン | 機械とSF |  |
| 112 | `lock_on` | ロックオン | 機械とSF |  |
| 113 | `gears` | 歯車がまわる | 機械とSF | ○ |
| 114 | `laser_hit` | レーザーが当たる | 機械とSF |  |
| 115 | `fireworks` | うち上げ花火 | 空とお祝い |  |
| 116 | `confetti` | クラッカー | 空とお祝い |  |
| 117 | `butterflies` | ちょうちょ | 空とお祝い | ○ |
| 118 | `rainbow` | にじ | 空とお祝い |  |
| 119 | `shooting_star` | ながれ星 | 空とお祝い |  |

前の64種：1 `step` 歩きの土ぼこり、2 `run` 走りの土ぼこり、3 `jump` ジャンプ、4 `double_jump` 2段ジャンプ、5 `land_soft` 着地（ふつう）、6 `land_heavy` 着地（高い所から）、7 `brake` 急ブレーキ、8 `wall_kick` 壁けり、9 `wind` 速く走る風、10 `splash` 水たまり、11 `leaves_kicked` 落ち葉をけちらす、12 `drift` 曲がり角のけむり、13 `change` 変身（共通）、14 `change_kooni` 変身：小鬼、15 `change_chochin` 変身：ちょうちん、16 `change_ittan` 変身：一反木綿、17 `change_slime` 変身：スライム、18 `change_human` 変身：人の子、19 `change_karakasa` 変身：からかさ、20 `change_tanuki` 変身：たぬき、21 `change_zori` 変身：ぞうり、22 `change_neko` 変身：ねこまた、23 `change_nue` 変身：鵺（雲だけ）、24 `surprise` びっくり、25 `wonder` はてな、26 `song` ごきげん（おんぷ）、27 `sweat` あせあせ、28 `angry` ぷんぷん、29 `sleepy` うとうと、30 `idea` ひらめき、31 `gloomy` しょんぼり、32 `friend` なかよくなった、33 `bond` 手をつないで輪になる、34 `place_found` 場所をみつけた、35 `picked_up` ひろった、36 `glint` ひろえる物のきらめき、37 `errand_done` 頼まれごと達成（花丸）、38 `form_won` 新しい姿をもらった、39 `rope_undone` 縄がほどける、40 `mist_parts` もやが晴れる、41 `area_open` 次のエリアが開く、42 `rope_holds` 縄にはばまれる、43 `guide_trail` 道しるべの光、44 `tag_touch` おにごっこ：タッチ、45 `tag_flee` おにごっこ：にげる、46 `hide_rustle` かくれんぼ：かくれている、47 `hide_found` かくれんぼ：みいつけた、48 `kite_wind` たこあげ：風をつかむ、49 `kite_high` たこあげ：高くあがった、50 `daruma_turn` だるま：ふりむいた、51 `daruma_still` だるま：ぴたっと止まる、52 `daruma_caught` だるま：うごいた！、53 `shadow_ring` かげふみ：ねらわれた影、54 `shadow_step` かげふみ：ふんだ！、55 `kagome_ring` かごめ：輪がまわる、56 `kagome_behind` かごめ：うしろの正面、57 `won` 遊びに勝った、58 `lost` 遊びに負けた、59 `steam` おやきの湯気、60 `falling_leaves` 舞い落ちる葉、61 `lamp_motes` 灯りにただよう光、62 `doves` はとが飛び立つ、63 `foxfire` きつね火、64 `rain` 天気雨
