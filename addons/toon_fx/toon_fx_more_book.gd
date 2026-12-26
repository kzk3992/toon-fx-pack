class_name ToonFxMoreBook
## The second book: effects for any game. The words are explained at the top of ToonFxTownBook.

const S := ToonFxPack.Shape
const F := ToonFxPack.Facing
const E := ToonFxPack.Ending

const FIRE: Array[Color] = [Color("fff3b0"), Color("ffb02e"), Color("f0522a")]
const HOT: Array[Color] = [Color("ffffff"), Color("ffe27a"), Color("ff9a2e")]
const SOOT: Array[Color] = [Color("8d7f86"), Color("62565f"), Color("40363f")]
const SMOKE: Array[Color] = [Color("f3ece6"), Color("cfc7cd"), Color("948d9f")]
const DUST: Array[Color] = [Color("e8cfae"), Color("c9a883"), Color("9a7a62")]
const STONE: Array[Color] = [Color("d9c3a5"), Color("a68a72"), Color("6d584f")]
const WATER: Array[Color] = [Color("eafcff"), Color("7fd0ee"), Color("3d86c6")]
const FOAM: Array[Color] = [Color("ffffff"), Color("d3f2fb"), Color("8fd0ea")]
const GLASS: Array[Color] = [Color("ffffff"), Color("a9e4f6d0"), Color("8fd3ee38")]
const ICE: Array[Color] = [Color("f6ffff"), Color("a8e4fa"), Color("5aa9de")]
const VOLT: Array[Color] = [Color("ffffff"), Color("ffe94d"), Color("f5a81e")]
const VOLT_BLUE: Array[Color] = [Color("ffffff"), Color("8fe6ff"), Color("3f8cf0")]
const WIND: Array[Color] = [Color("ffffff"), Color("cfeee6"), Color("86c4be")]
const STEEL: Array[Color] = [Color("ffffff"), Color("bfe6ff"), Color("5c9be0")]
const CRIMSON: Array[Color] = [Color("fff0d8"), Color("ff6b4a"), Color("b7213c")]
const GOLD: Array[Color] = [Color("fff6cf"), Color("ffc94f"), Color("f08a2c")]
const WHITE: Array[Color] = [Color("ffffff"), Color("fff1d8"), Color("ffd9a0")]
const ARCANE: Array[Color] = [Color("fbe8ff"), Color("c58bff"), Color("7a48d8")]
const HOLY: Array[Color] = [Color("ffffff"), Color("c9f7b0"), Color("63c96e")]
const HEX: Array[Color] = [Color("c98af0"), Color("7a3fae"), Color("3e1f63")]
const VENOM: Array[Color] = [Color("e3ff8a"), Color("93d13c"), Color("4c8a2e")]
const CYBER: Array[Color] = [Color("eaffff"), Color("4df0e0"), Color("1c93c8")]
const SHELL: Array[Color] = [Color("e6fbff"), Color("7fd8ffb0"), Color("4aa6f030")]
const SEAL: Array[Color] = [Color("ff4a63"), Color("ffd1d8"), Color("c81e48")]
const METAL: Array[Color] = [Color("eceff4"), Color("aab4c4"), Color("5e677a")]
const FEAST: Array[Color] = [Color("ff5f6d"), Color("ffd23f"), Color("3fc6c0")]
const FEAST_2: Array[Color] = [Color("8f7bff"), Color("ff9ad0"), Color("7be07a")]
const GEMS: Array[Color] = [Color("f2fbff"), Color("63d3ff"), Color("2a78d8")]
const FALL := Vector3(0, -9.0, 0)

const GROUPS: Array[String] = ["炎", "水と氷", "雷・風・土", "斬る・当てる", "魔法", "体の状態", "ごほうび", "機械とSF", "空とお祝い"]

const ALL := {
	# ---- 炎
	"fire_burst": { title = "火の玉がはじける", group = 0, layers = [
		{ shape = S.BURST, tones = HOT, energy = 1.25, y = 0.7, size = 0.75, swell = Vector3(0.3, 0.35, 0.35), life = 0.34 },
		{ shape = S.FLAME, facing = F.CAMERA, tones = FIRE, energy = 1.1, n = 11, r = 0.12, y = 0.6, out = [1.2, 2.2], up = [0.2, 1.6], drag = 3.2, size = [0.20, 0.34], life = [0.45, 0.75], swell = Vector3(0.4, 0.15, 0.4) },
		{ shape = S.PUFF, ending = E.HOLES, tones = SOOT, n = 6, r = 0.2, y = 0.75, out = [0.5, 1.0], up = [0.6, 1.1], drag = 1.8, size = [0.18, 0.28], delay = [0.15, 0.3], life = [0.6, 0.9] },
		{ shape = S.STROKE, facing = F.WAY, tones = FIRE, energy = 1.2, n = 12, y = 0.7, out = [3.0, 4.6], up = [-0.6, 2.4], drag = 3.0, pull = Vector3(0, -3, 0), size = [0.10, 0.17], stretch = Vector2(0.26, 1), life = [0.35, 0.6] },
	] },
	"explosion": { title = "大ばくはつ", group = 0, layers = [
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = GOLD, energy = 1.1, y = 0.05, size = 2.1, form = 0.16, swell = Vector3(0.1, 0.8, 0.2), life = 0.6 },
		{ shape = S.PUFF, ending = E.HOLES, tones = SOOT, n = 14, r = 0.3, y = [0.2, 1.0], out = [1.2, 2.2], up = [0.4, 1.8], drag = 2.4, size = [0.40, 0.62], delay = [0.06, 0.16], life = [0.9, 1.4], spin = [-30, 30] },
		{ shape = S.PUFF, ending = E.HOLES, tones = FIRE, energy = 1.1, n = 11, r = 0.2, y = [0.3, 0.9], out = [0.9, 1.7], up = [0.4, 1.5], drag = 3.0, size = [0.38, 0.58], life = [0.45, 0.7] },
		{ shape = S.BURST, tones = HOT, energy = 1.3, y = 0.7, size = 1.25, swell = Vector3(0.25, 0.3, 0.3), life = 0.32 },
		{ shape = S.ROCK, facing = F.CAMERA, tones = SOOT, n = 12, y = 0.4, out = [1.8, 3.6], up = [3.0, 5.0], pull = FALL, lands = true, size = [0.05, 0.11], spin = [-500, 500], life = [0.9, 1.3], swell = Vector3(1, 0.01, 0.75) },
	] },
	"fire_pillar": { title = "火ばしら", group = 0, layers = [
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = FIRE, energy = 1.1, y = 0.04, size = 0.95, form = 0.3, swell = Vector3(0.3, 0.2, 0.55), life = 1.5 },
		{ shape = S.FLAME, facing = F.UPRIGHT, tones = [Color("ffb02e"), Color("f0522a"), Color("b52a2a")], energy = 1.0, n = 26, even = false, r = [0.1, 0.42], y = [0.15, 0.4], up = [2.4, 4.2], drag = 1.1, size = [0.32, 0.50], stretch = Vector2(0.8, 1.2), delay = [0, 0.9], life = [0.5, 0.75], swell = Vector3(0.5, 0.2, 0.35) },
		{ shape = S.FLAME, facing = F.UPRIGHT, tones = HOT, energy = 1.25, n = 18, even = false, r = [0, 0.2], y = [0.1, 0.3], up = [2.0, 3.6], drag = 1.1, size = [0.22, 0.36], stretch = Vector2(0.75, 1.2), delay = [0.05, 0.9], life = [0.45, 0.65], swell = Vector3(0.5, 0.2, 0.35) },
		{ shape = S.STROKE, facing = F.WAY, tones = FIRE, energy = 1.2, n = 14, even = false, r = [0.2, 0.6], y = 0.2, up = [3.0, 5.0], out = [0.1, 0.5], drag = 1.0, size = [0.05, 0.09], stretch = Vector2(0.3, 1), delay = [0, 1.0], life = [0.5, 0.8] },
	] },
	"campfire": { title = "たき火", group = 0, endless = true, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 5, even = false, r = [0, 0.1], y = 0.9, up = [0.5, 0.7], wobble = Vector2(0.06, 0.4), size = [0.10, 0.18], delay = [0, 2.0], life = 2.0, at = Vector3(0.8, 0, 0) },
		{ shape = S.FLAME, facing = F.UPRIGHT, tones = [Color("ffb02e"), Color("f0522a"), Color("b52a2a")], energy = 1.0, n = 8, even = false, r = [0.02, 0.2], y = [0.22, 0.32], up = [0.3, 0.6], size = [0.24, 0.34], delay = [0, 0.8], life = 0.8, swell = Vector3(0.3, 0.3, 0.4), at = Vector3(0.8, 0, 0) },
		{ shape = S.FLAME, facing = F.UPRIGHT, tones = HOT, energy = 1.2, n = 5, even = false, r = [0, 0.1], y = [0.18, 0.24], up = [0.2, 0.4], size = [0.15, 0.22], delay = [0, 0.7], life = 0.7, swell = Vector3(0.3, 0.3, 0.4), at = Vector3(0.8, 0, 0) },
		{ shape = S.ORB, tones = FIRE, energy = 1.2, n = 6, even = false, r = [0, 0.2], y = 0.4, up = [0.7, 1.2], wobble = Vector2(0.10, 0.8), size = [0.018, 0.03], delay = [0, 1.4], life = 1.4, at = Vector3(0.8, 0, 0) },
	] },
	"embers": { title = "舞いあがる火の粉", group = 0, endless = true, layers = [
		{ shape = S.ORB, tones = FIRE, energy = 1.2, n = 26, even = false, r = [0.2, 1.8], y = [0, 0.4], up = [0.5, 1.0], wobble = Vector2(0.16, 0.5), size = [0.035, 0.075], delay = [0, 2.6], life = 2.6, form = 0.5 },
		{ shape = S.FLAME, tones = FIRE, energy = 1.1, n = 9, even = false, r = [0.4, 1.5], y = [0, 0.3], up = [0.4, 0.8], wobble = Vector2(0.14, 0.5), size = [0.08, 0.15], delay = [0, 2.2], life = 2.2 },
	] },

	# ---- 水と氷
	"water_column": { title = "ふき上がる水", group = 1, layers = [
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = FOAM, n = 3, y = 0.04, step = 0.28, size = [0.9, 1.4], form = 0.14, swell = Vector3(0.2, 0.8, 0.3), life = 0.8 },
		{ shape = S.DROP, facing = F.WAY, tones = WATER, n = 30, even = false, r = [0, 0.16], y = 0.05, up = [5.0, 6.6], out = [0.15, 0.7], pull = FALL, size = [0.13, 0.24], stretch = Vector2(0.75, 1.15), delay = [0, 0.7], life = [0.9, 1.25], swell = Vector3(0.6, 0.1, 0.8) },
		{ shape = S.PUFF, tones = FOAM, n = 9, r = 0.3, y = 0.1, out = [0.5, 0.9], up = [0.4, 0.9], drag = 2.0, size = [0.16, 0.26], delay = [0, 0.6], life = [0.5, 0.8] },
		{ shape = S.PUFF, tones = FOAM, n = 7, even = false, r = [0, 0.3], y = [1.7, 2.0], out = [0.3, 0.8], pull = Vector3(0, -4, 0), size = [0.14, 0.24], delay = [0.45, 1.0], life = [0.5, 0.7] },
	] },
	"bubbles": { title = "シャボン玉", group = 1, endless = true, layers = [
		{ shape = S.BUBBLE, tones = GLASS, energy = 1.0, n = 14, even = false, r = [0.2, 1.3], y = [0.1, 0.9], up = [0.25, 0.55], wobble = Vector2(0.14, 0.35), size = [0.06, 0.19], delay = [0, 3.0], life = 3.0, ending = E.THIN, swell = Vector3(0.2, 0.15, 0.95) },
	] },
	"ripples": { title = "水面の波紋", group = 1, layers = [
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = FOAM, energy = 1.0, n = 4, y = 0.04, step = 0.24, size = 1.7, form = 0.09, swell = Vector3(0.05, 0.95, 0.35), life = 1.5 },
		{ shape = S.DROP, facing = F.WAY, tones = WATER, n = 7, y = 0.05, out = [0.4, 0.9], up = [1.8, 2.6], pull = FALL, lands = true, size = [0.05, 0.09], life = [0.45, 0.6] },
	] },
	"ice_spikes": { title = "つき出す氷", group = 1, layers = [
		{ shape = S.PUFF, tones = FOAM, n = 10, r = 0.75, y = 0.08, out = [0.5, 1.0], up = [0.1, 0.4], drag = 2.5, size = [0.14, 0.24], life = [0.6, 0.9] },
		{ shape = S.SHARD, facing = F.UPRIGHT, tones = ICE, energy = 1.0, n = 7, arc = [-150, 150], r = [0.55, 0.85], y = -0.55, up = 7.0, drag = 8.0, size = [0.42, 0.62], stretch = Vector2(0.75, 1), delay = [0, 0.22], life = [1.5, 1.7], swell = Vector3(0.8, 0.05, 0.86), turn = [-22, 22], near = 0.0 },
		{ shape = S.SHARD, facing = F.UPRIGHT, tones = ICE, energy = 1.0, n = 8, arc = [-170, 190], r = [0.7, 1.15], y = -0.32, up = 4.2, drag = 8.0, size = [0.20, 0.32], stretch = Vector2(0.8, 1), delay = [0.12, 0.32], life = [1.3, 1.5], swell = Vector3(0.8, 0.05, 0.86), turn = [-34, 34], near = 0.0 },
		{ shape = S.GLINT, tones = FOAM, energy = 1.3, n = 8, even = false, r = [0.4, 1.0], y = [0.3, 1.1], size = [0.05, 0.11], delay = [0.2, 1.2], life = [0.3, 0.5] },
	] },
	"ice_break": { title = "氷がくだける", group = 1, layers = [
		{ shape = S.BURST, tones = FOAM, energy = 1.1, y = 0.7, size = 0.7, swell = Vector3(0.3, 0.3, 0.3), life = 0.3 },
		{ shape = S.SHARD, facing = F.TUMBLE, tones = ICE, energy = 1.0, n = 20, r = 0.2, y = [0.3, 1.1], out = [1.2, 2.8], up = [0.8, 3.2], pull = FALL, lands = true, size = [0.10, 0.22], spin = [-400, 400], life = [0.9, 1.3], swell = Vector3(1, 0.01, 0.7) },
		{ shape = S.SNOW, tones = FOAM, energy = 1.1, n = 7, r = 0.3, y = 0.7, out = [0.4, 1.0], up = [0.1, 0.8], drag = 1.6, size = [0.07, 0.13], spin = [-90, 90], life = [0.8, 1.2] },
	] },
	"snowfall": { title = "ゆき", group = 1, endless = true, layers = [
		{ shape = S.ORB, tones = FOAM, energy = 0.98, n = 40, even = false, r = [0.2, 2.6], y = [2.3, 2.9], up = [-0.8, -0.55], wobble = Vector2(0.16, 0.3), lands = true, size = [0.035, 0.065], delay = [0, 4.0], life = 4.0, form = 0.75 },
		{ shape = S.SNOW, tones = FOAM, energy = 1.05, n = 18, even = false, r = [0.3, 2.2], y = [2.3, 2.9], up = [-0.75, -0.55], wobble = Vector2(0.2, 0.3), lands = true, size = [0.08, 0.14], spin = [-60, 60], delay = [0, 4.0], life = 4.0 },
	] },

	# ---- 雷・風・土
	"bolt": { title = "落雷", group = 2, layers = [
		{ shape = S.CRACK, facing = F.GROUND, tones = SOOT, y = 0.03, size = 1.15, swell = Vector3(1, 0.08, 0.7), delay = 0.06, life = 1.3 },
		{ shape = S.BOLT, facing = F.UPRIGHT, ending = E.THIN, tones = VOLT, energy = 1.35, y = 1.45, size = 1.45, stretch = Vector2(0.55, 1), swell = Vector3(1, 0.01, 0.35), life = 0.5, near = 0.3 },
		{ shape = S.BURST, facing = F.CAMERA, tones = VOLT, energy = 1.2, y = 0.16, size = 0.5, swell = Vector3(0.3, 0.25, 0.4), life = 0.4 },
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = VOLT, energy = 1.1, y = 0.05, size = 1.2, form = 0.14, swell = Vector3(0.1, 0.8, 0.2), life = 0.45 },
		{ shape = S.STROKE, facing = F.WAY, tones = VOLT, energy = 1.3, n = 12, y = 0.1, out = [1.6, 3.0], up = [1.4, 3.0], pull = FALL, size = [0.08, 0.13], stretch = Vector2(0.25, 1), life = [0.35, 0.6] },
	] },
	"spark_hit": { title = "電気がはじける", group = 2, layers = [
		{ shape = S.BOLT, facing = F.WAY, ending = E.THIN, tones = VOLT_BLUE, energy = 1.3, n = 7, r = 0.38, y = 0.7, out = 0.5, up = [-0.35, 0.35], size = [0.26, 0.38], stretch = Vector2(0.7, 1), delay = [0, 0.18], life = [0.3, 0.45], swell = Vector3(0.7, 0.1, 0.3) },
		{ shape = S.ORB, tones = VOLT_BLUE, energy = 1.2, y = 0.7, size = 0.30, form = 0.5, swell = Vector3(0.4, 0.2, 0.3), life = 0.42 },
		{ shape = S.GLINT, tones = VOLT_BLUE, energy = 1.4, n = 9, r = 0.3, y = 0.7, out = [0.8, 1.6], up = [-0.8, 1.0], drag = 2.4, size = [0.06, 0.12], life = [0.3, 0.5] },
	] },
	"static_charge": { title = "びりびり帯電", group = 2, endless = true, layers = [
		{ shape = S.BOLT, facing = F.CAMERA, ending = E.THIN, tones = VOLT, energy = 1.25, n = 8, even = false, r = [0.26, 0.42], y = [0.25, 1.15], size = [0.12, 0.20], stretch = Vector2(0.8, 1), turn = [0, 360], delay = [0, 0.9], life = 0.9, swell = Vector3(0.5, 0.12, 0.35) },
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = VOLT, energy = 1.1, n = 2, y = 0.04, step = 0.6, size = 0.5, form = 0.12, swell = Vector3(0.5, 0.7, 0.3), life = 1.2 },
	] },
	"tornado": { title = "たつまき", group = 2, endless = true, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 9, r = [0.3, 0.6], y = 0.08, up = [0.1, 0.4], orbit = 4.0, size = [0.12, 0.2], delay = [0, 0.8], life = 0.8 },
		{ shape = S.TWISTER, facing = F.UPRIGHT, tones = WIND, energy = 0.95, y = 1.12, size = 1.1, stretch = Vector2(0.85, 1), life = 1.0, swell = Vector3(1, 0.01, 1), near = 0.45 },
		{ shape = S.LEAF, facing = F.TUMBLE, varied = true, tones = [Color("9ccb55"), Color("e9b04a"), Color("d9692f")], n = 9, even = false, r = [0.4, 0.8], y = [0.1, 0.8], up = [0.5, 1.1], out = [0.05, 0.3], orbit = 5.0, size = [0.05, 0.08], spin = [-400, 400], delay = [0, 1.4], life = 1.4 },
	] },
	"rock_burst": { title = "岩がはじける", group = 2, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 11, r = 0.3, y = 0.15, out = [1.2, 2.2], up = [0.3, 1.0], drag = 2.6, size = [0.24, 0.40], life = [0.7, 1.0] },
		{ shape = S.ROCK, tones = STONE, n = 15, r = 0.2, y = 0.2, out = [0.8, 2.4], up = [2.6, 5.0], pull = FALL, lands = true, size = [0.09, 0.22], spin = [-300, 300], life = [1.2, 1.5], swell = Vector3(1, 0.01, 0.8) },
		{ shape = S.ROCK, tones = STONE, n = 14, r = 0.3, y = 0.1, out = [1.4, 3.2], up = [1.2, 3.4], pull = FALL, lands = true, size = [0.03, 0.07], spin = [-500, 500], life = [0.9, 1.4], swell = Vector3(1, 0.01, 0.8) },
	] },
	"ground_crack": { title = "地割れ", group = 2, layers = [
		{ shape = S.CRACK, facing = F.GROUND, tones = [Color("ffd27a"), Color("a0522e"), Color("3a2226")], y = 0.03, size = 1.9, swell = Vector3(1, 0.16, 0.75), life = 1.9 },
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = DUST, y = 0.05, size = 2.0, form = 0.12, swell = Vector3(0.1, 0.8, 0.2), life = 0.6 },
		{ shape = S.ROCK, tones = STONE, n = 14, even = false, r = [0.3, 1.5], y = 0.0, up = [1.4, 3.0], pull = FALL, lands = true, size = [0.05, 0.12], spin = [-300, 300], delay = [0.03, 0.22], life = [0.8, 1.2], swell = Vector3(1, 0.01, 0.75) },
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 12, even = false, r = [0.3, 1.6], y = 0.08, up = [0.3, 0.8], drag = 1.6, size = [0.12, 0.24], delay = [0.04, 0.25], life = [0.6, 0.9] },
	] },

	# ---- 斬る・当てる
	"slash": { title = "ひと振り", group = 3, layers = [
		{ shape = S.ARC, tones = STEEL, energy = 1.2, y = 0.75, size = 1.0, stretch = Vector2(1, 0.72), turn = 20, form = 0.42, swell = Vector3(0.9, 0.3, 1), life = 0.42, near = 0.6 },
		{ shape = S.STROKE, facing = F.WAY, tones = STEEL, energy = 1.3, n = 6, arc = [20, 130], r = 0.7, y = 0.7, round = [1.4, 2.4], out = [0.4, 0.9], up = [-0.4, 0.4], drag = 3.0, size = [0.08, 0.13], stretch = Vector2(0.2, 1), delay = [0.1, 0.18], life = [0.25, 0.4] },
	] },
	"slash_cross": { title = "十字斬り", group = 3, layers = [
		{ shape = S.STROKE, tones = CRIMSON, energy = 1.2, y = 0.75, size = 1.15, stretch = Vector2(0.13, 1), turn = 48, swell = Vector3(0.2, 0.25, 0.35), life = 0.42, near = 0.6 },
		{ shape = S.STROKE, tones = CRIMSON, energy = 1.2, y = 0.75, size = 1.15, stretch = Vector2(0.13, 1), turn = -48, delay = 0.16, swell = Vector3(0.2, 0.25, 0.35), life = 0.46, near = 0.62 },
		{ shape = S.BURST, tones = CRIMSON, energy = 1.25, y = 0.75, size = 0.42, delay = 0.24, swell = Vector3(0.3, 0.3, 0.35), life = 0.34, near = 0.64 },
		{ shape = S.GLINT, tones = WHITE, energy = 1.3, n = 8, y = 0.75, out = [1.4, 2.4], up = [-1.2, 1.4], drag = 3.0, size = [0.06, 0.11], delay = 0.26, life = [0.3, 0.5] },
	] },
	"slash_spin": { title = "回転斬り", group = 3, layers = [
		{ shape = S.ARC, facing = F.GROUND, tones = STEEL, energy = 1.2, n = 2, y = [0.45, 0.65], step = 0.12, size = [1.25, 1.4], turn = [0, 180], form = 1.34, swell = Vector3(0.9, 0.2, 1), life = 0.55 },
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 12, r = 0.5, y = 0.08, round = [1.4, 2.2], out = [0.5, 1.0], drag = 3.0, size = [0.12, 0.2], life = [0.4, 0.65] },
		{ shape = S.STROKE, facing = F.WAY, tones = STEEL, energy = 1.3, n = 10, r = 1.1, y = [0.4, 0.8], round = [2.0, 3.4], out = [0.6, 1.0], drag = 3.0, size = [0.07, 0.12], stretch = Vector2(0.2, 1), delay = [0, 0.25], life = [0.25, 0.4] },
	] },
	"thrust": { title = "突き", group = 3, layers = [
		{ shape = S.STROKE, facing = F.WAY, tones = STEEL, energy = 1.2, y = 0.72, ahead = 7.0, drag = 7.0, size = 0.75, stretch = Vector2(0.13, 1), swell = Vector3(0.4, 0.3, 0.45), life = 0.4 },
		{ shape = S.STROKE, facing = F.WAY, tones = STEEL, energy = 1.2, n = 6, r = 0.16, y = [0.56, 0.90], ahead = [4.0, 7.5], drag = 6.0, size = [0.22, 0.36], stretch = Vector2(0.08, 1), delay = [0.02, 0.12], life = [0.25, 0.36] },
		{ shape = S.BURST, tones = STEEL, energy = 1.25, at = Vector3(0, 0.72, -1.5), size = 0.32, delay = 0.12, swell = Vector3(0.3, 0.3, 0.35), life = 0.3 },
	] },
	"hit_light": { title = "軽くヒット", group = 3, layers = [
		{ shape = S.BURST, tones = GOLD, energy = 1.2, y = 0.75, size = 0.38, turn = [0, 40], swell = Vector3(0.3, 0.3, 0.35), pop = 0.15, life = 0.32, near = 0.5 },
		{ shape = S.STROKE, facing = F.WAY, tones = GOLD, energy = 1.2, n = 7, r = 0.1, y = 0.75, out = [1.6, 2.6], up = [-1.0, 1.4], drag = 4.0, size = [0.07, 0.12], stretch = Vector2(0.28, 1), life = [0.22, 0.36], near = 0.4 },
	] },
	"hit_heavy": { title = "重くヒット", group = 3, layers = [
		{ shape = S.FOCUS, ending = E.FADE, tones = WHITE, energy = 1.05, y = 0.75, size = 1.35, near = 0.9, form = 0.52, swell = Vector3(0.75, 0.3, 0.5), life = 0.45 },
		{ shape = S.BURST, tones = CRIMSON, energy = 1.2, y = 0.75, size = 0.85, swell = Vector3(0.3, 0.3, 0.4), pop = 0.15, life = 0.42, near = 0.5 },
		{ shape = S.RING, ending = E.THIN, tones = WHITE, energy = 1.2, y = 0.75, size = 0.78, form = 0.15, swell = Vector3(0.2, 0.8, 0.25), life = 0.45, near = 0.45 },
		{ shape = S.STAR, tones = GOLD, energy = 1.2, n = 7, y = 0.8, out = [1.2, 2.2], up = [0.6, 2.6], pull = Vector3(0, -6, 0), size = [0.07, 0.13], spin = [-300, 300], life = [0.5, 0.8], near = 0.4 },
	] },
	"guard": { title = "たてで受ける", group = 3, layers = [
		{ shape = S.CELLS, ending = E.THIN, tones = SHELL, energy = 1.15, y = 0.65, size = 0.75, swell = Vector3(0.7, 0.15, 0.5), pop = 0.1, life = 0.7, near = 0.55 },
		{ shape = S.RING, ending = E.THIN, tones = STEEL, energy = 1.2, y = 0.65, size = 1.0, form = 0.12, swell = Vector3(0.6, 0.8, 0.2), life = 0.45, near = 0.5 },
		{ shape = S.GLINT, tones = STEEL, energy = 1.3, n = 8, r = 0.5, y = 0.65, out = [0.8, 1.5], up = [-0.8, 0.9], drag = 2.5, size = [0.06, 0.11], life = [0.3, 0.5], near = 0.5 },
	] },
	"parry": { title = "はじき返す", group = 3, layers = [
		{ shape = S.GLINT, tones = WHITE, energy = 1.35, at = Vector3(0, 0.85, -0.35), size = 0.62, turn = 20, spin = 60, swell = Vector3(0.2, 0.25, 0.35), life = 0.42, near = 0.5 },
		{ shape = S.RING, ending = E.THIN, tones = GOLD, energy = 1.2, at = Vector3(0, 0.85, -0.35), size = 0.62, form = 0.13, swell = Vector3(0.2, 0.8, 0.25), life = 0.4, near = 0.45 },
		{ shape = S.STROKE, facing = F.WAY, tones = GOLD, energy = 1.3, n = 14, arc = [-80, 80], at = Vector3(0, 0.85, -0.35), out = [1.8, 3.6], up = [0.2, 2.6], pull = FALL, size = [0.05, 0.10], stretch = Vector2(0.24, 1), life = [0.35, 0.6] },
	] },

	# ---- 魔法
	"magic_circle": { title = "魔法陣", group = 4, endless = true, layers = [
		{ shape = S.CIRCLE, facing = F.GROUND, tones = ARCANE, energy = 1.2, y = 0.05, size = 1.15, spin = 60, life = 6.0, swell = Vector3(1, 0.01, 1) },
		{ shape = S.STROKE, facing = F.UPRIGHT, tones = ARCANE, energy = 1.15, n = 14, even = false, r = [0.9, 1.1], y = 0.2, up = [0.5, 0.9], size = [0.12, 0.24], stretch = Vector2(0.08, 1), delay = [0, 1.4], life = 1.4 },
		{ shape = S.ORB, tones = ARCANE, energy = 1.2, n = 10, even = false, r = [0.2, 1.0], y = 0.05, up = [0.5, 0.9], wobble = Vector2(0.05, 0.5), size = [0.02, 0.04], delay = [0, 1.8], life = 1.8 },
	] },
	"summon": { title = "よび出す", group = 4, layers = [
		{ shape = S.CIRCLE, facing = F.GROUND, ending = E.THIN, tones = ARCANE, energy = 1.2, y = 0.05, size = 1.2, spin = 70, swell = Vector3(0.85, 0.32, 0.8), life = 1.9 },
		{ shape = S.STROKE, facing = F.UPRIGHT, tones = ARCANE, energy = 1.2, n = 16, r = [0.45, 1.05], y = 0.7, up = [0.6, 1.4], size = [0.55, 0.95], stretch = Vector2(0.05, 1), delay = [0.6, 0.95], life = [0.5, 0.75], swell = Vector3(0.2, 0.4, 0.4) },
		{ shape = S.PUFF, tones = ARCANE, energy = 1.0, n = 11, r = 0.3, y = 0.15, out = [0.9, 1.6], up = [0.2, 0.9], drag = 2.6, size = [0.18, 0.30], delay = [0.95, 1.05], life = [0.6, 0.85] },
		{ shape = S.STAR, tones = WHITE, energy = 1.25, n = 9, r = 0.3, y = 0.8, out = [0.7, 1.4], up = [0.4, 1.6], drag = 1.8, size = [0.05, 0.10], spin = [-200, 200], delay = 1.0, life = [0.6, 0.85] },
	] },
	"heal": { title = "回復", group = 4, layers = [
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = HOLY, energy = 1.1, n = 2, y = 0.05, step = 0.3, size = 0.85, form = 0.16, swell = Vector3(0.3, 0.7, 0.3), life = 0.9 },
		{ shape = S.PLUS, tones = HOLY, energy = 1.15, n = 12, even = false, r = [0.3, 0.6], y = [0.05, 0.6], up = [0.7, 1.2], drag = 0.6, size = [0.08, 0.15], delay = [0, 0.7], life = [0.7, 1.0] },
		{ shape = S.LEAF, tones = [Color("c9f7b0"), Color("8fdc7c"), Color("4faa5a")], energy = 1.0, n = 7, r = 0.5, y = 0.2, up = [0.8, 1.2], orbit = 3.0, size = [0.06, 0.10], spin = [-120, 120], delay = [0, 0.4], life = [0.9, 1.2] },
		{ shape = S.ORB, tones = HOLY, energy = 1.2, n = 10, even = false, r = [0.2, 0.7], y = 0.1, up = [0.8, 1.5], size = [0.02, 0.04], delay = [0, 0.8], life = [0.7, 1.0] },
	] },
	"barrier": { title = "まもりの結界", group = 4, endless = true, layers = [
		{ shape = S.CELLS, tones = SHELL, energy = 1.1, y = 0.66, size = 0.92, life = 3.0, swell = Vector3(1, 0.01, 1), near = 0.7 },
		{ shape = S.RING, facing = F.GROUND, tones = STEEL, energy = 1.1, y = 0.05, size = 0.9, form = 0.10, spin = 60, life = 6.0, swell = Vector3(1, 0.01, 1) },
	] },
	"curse": { title = "のろい", group = 4, endless = true, layers = [
		{ shape = S.PUFF, tones = HEX, n = 11, even = false, r = [0.25, 0.5], y = [0.0, 0.2], up = [0.4, 0.8], orbit = 1.2, size = [0.13, 0.24], delay = [0, 1.7], life = 1.7, swell = Vector3(0.3, 0.3, 0.45) },
		{ shape = S.SKULL, tones = [Color("f4ecff"), Color("cdb2ea"), Color("3e1f63")], energy = 1.0, n = 3, r = 0.42, y = [0.8, 1.1], up = [0.18, 0.28], orbit = 1.2, size = [0.13, 0.17], delay = [0, 2.1], life = 2.1, swell = Vector3(0.2, 0.25, 0.7), near = 0.3 },
		{ shape = S.SPIRAL, facing = F.GROUND, tones = HEX, y = 0.04, size = 0.75, form = 1.6, spin = -120, life = 3.0, swell = Vector3(1, 0.01, 1) },
	] },
	"charge_up": { title = "力をためる", group = 4, endless = true, layers = [
		{ shape = S.STROKE, facing = F.WAY, tones = GOLD, energy = 1.25, n = 18, even = false, r = [0.9, 1.2], y = [0.1, 1.4], out = [-1.5, -1.1], size = [0.09, 0.16], stretch = Vector2(0.16, 1), delay = [0, 0.7], life = 0.7, swell = Vector3(0.2, 0.3, 0.6) },
		{ shape = S.ORB, tones = GOLD, energy = 1.2, n = 2, at = Vector3(0, 0.72, 0), step = 0.35, size = 0.28, form = 0.5, life = 0.7, swell = Vector3(0.3, 0.8, 0.8), near = 0.5 },
		{ shape = S.RING, facing = F.GROUND, tones = GOLD, energy = 1.1, y = 0.05, size = 0.8, form = 0.14, spin = 120, life = 3.0, swell = Vector3(1, 0.01, 1) },
	] },
	"teleport": { title = "しゅんかん移動", group = 4, layers = [
		{ shape = S.STROKE, facing = F.UPRIGHT, tones = VOLT_BLUE, energy = 1.25, y = 1.1, size = 1.25, stretch = Vector2(0.34, 1), swell = Vector3(0.1, 0.3, 0.3), life = 0.5, near = 0.4 },
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = VOLT_BLUE, energy = 1.15, n = 4, y = [0.1, 1.4], step = 0.07, size = [0.5, 0.75], form = 0.16, swell = Vector3(1.2, 0.8, 0.25), life = 0.55 },
		{ shape = S.PIXEL, tones = VOLT_BLUE, energy = 1.2, n = 22, even = false, r = [0.1, 0.4], y = [0.1, 1.2], up = [0.8, 2.6], drag = 1.0, size = [0.025, 0.06], delay = [0.05, 0.35], life = [0.5, 0.8] },
	] },
	"time_stop": { title = "時間を止める", group = 4, layers = [
		{ shape = S.RING, ending = E.THIN, tones = ARCANE, energy = 1.1, n = 2, y = 1.02, step = 0.14, size = 1.0, form = 0.08, swell = Vector3(0.2, 0.7, 0.3), life = 1.0, near = 0.3 },
		{ shape = S.CLOCK, tones = [Color("fffaf0"), Color("c58bff"), Color("4a2d86")], energy = 1.05, y = 1.75, size = 0.42, form = 2.0, swell = Vector3(0.1, 0.18, 0.88), pop = 0.15, life = 1.7, near = 0.6 },
		{ shape = S.GEAR, tones = ARCANE, energy = 0.95, n = 5, r = 0.95, y = [0.4, 1.5], size = [0.10, 0.20], spin = [-90, 90], delay = [0.1, 0.35], life = [1.1, 1.3] },
		{ shape = S.GLINT, tones = WHITE, energy = 1.3, n = 9, even = false, r = [0.4, 1.2], y = [0.3, 1.7], size = [0.05, 0.09], delay = [0.2, 1.0], life = 0.5 },
	] },

	# ---- 体の状態
	"power_up": { title = "力があがる", group = 5, layers = [
		{ shape = S.FLAME, facing = F.UPRIGHT, tones = CRIMSON, energy = 1.05, n = 12, r = 0.36, y = [0.25, 0.4], up = [0.5, 1.0], size = [0.28, 0.44], stretch = Vector2(0.7, 1.2), delay = [0, 0.5], life = [0.5, 0.7] },
		{ shape = S.CHEVRON, tones = [Color("ffd23f"), Color("ff8a2e"), Color("b7213c")], energy = 1.15, n = 8, even = false, r = [0.45, 0.7], y = [0.2, 0.6], up = [1.1, 1.7], drag = 0.8, size = [0.15, 0.23], delay = [0.05, 0.6], life = [0.6, 0.8], near = 0.4 },
	] },
	"speed_up": { title = "速さがあがる", group = 5, layers = [
		{ shape = S.CHEVRON, tones = [Color("4df0e0"), Color("1c93c8"), Color("1c93c8")], energy = 1.2, n = 6, even = false, r = [0.45, 0.7], y = [0.2, 0.6], up = [1.4, 2.0], drag = 0.8, size = [0.15, 0.23], delay = [0, 0.5], life = [0.5, 0.7], near = 0.4 },
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = CYBER, energy = 1.1, n = 4, y = 0.1, up = 1.8, step = 0.13, size = 0.62, form = 0.13, swell = Vector3(1, 0.1, 0.3), life = 0.65 },
		{ shape = S.STROKE, facing = F.UPRIGHT, tones = CYBER, energy = 1.2, n = 14, even = false, r = [0.4, 0.65], y = 0.3, up = [2.0, 3.2], size = [0.12, 0.2], stretch = Vector2(0.09, 1), delay = [0, 0.6], life = [0.35, 0.5] },
	] },
	"poison": { title = "どく", group = 5, endless = true, layers = [
		{ shape = S.BLOB, tones = VENOM, energy = 0.98, n = 11, even = false, r = [0.12, 0.42], y = [0.3, 1.0], up = [0.35, 0.6], wobble = Vector2(0.05, 0.8), size = [0.035, 0.085], delay = [0, 1.4], life = 1.4, swell = Vector3(0.1, 0.4, 0.85), near = 0.35 },
		{ shape = S.SKULL, tones = [Color("f4ffd0"), Color("b8dc6a"), Color("3a6a28")], energy = 1.0, at = Vector3(0, 1.45, 0), up = 0.12, size = 0.15, life = 1.8, swell = Vector3(0.2, 0.2, 0.75), near = 0.3 },
		{ shape = S.PUFF, facing = F.GROUND, tones = [Color("93d13c"), Color("6fb032"), Color("4c8a2e")], y = 0.03, size = 0.50, life = 4.0, swell = Vector3(0.9, 0.3, 1) },
	] },
	"stun": { title = "目がまわる", group = 5, endless = true, layers = [
		{ shape = S.STAR, tones = GOLD, energy = 1.15, n = 4, r = 0.34, y = 1.30, orbit = 3.1416, size = 0.12, spin = 90, life = 2.0, swell = Vector3(1, 0.01, 1) },
		{ shape = S.RING, facing = F.GROUND, tones = WHITE, energy = 1.0, y = 1.30, size = 0.36, form = 0.10, spin = 180, life = 2.0, swell = Vector3(1, 0.01, 1) },
		{ shape = S.SPIRAL, tones = GOLD, energy = 1.1, n = 2, r = 0.34, arc = [45, 405], y = 1.30, orbit = 3.1416, size = 0.07, form = 1.2, spin = -180, life = 2.0, swell = Vector3(1, 0.01, 1) },
	] },
	"burning": { title = "もえている", group = 5, endless = true, layers = [
		{ shape = S.FLAME, facing = F.CAMERA, tones = FIRE, energy = 1.1, n = 14, even = false, r = [0.16, 0.34], y = [0.15, 1.1], up = [0.4, 0.8], size = [0.14, 0.26], delay = [0, 0.8], life = 0.8, swell = Vector3(0.3, 0.3, 0.4), near = 0.3 },
		{ shape = S.PUFF, ending = E.HOLES, tones = SOOT, n = 5, even = false, r = [0, 0.2], y = 1.3, up = [0.5, 0.8], size = [0.08, 0.15], delay = [0, 1.3], life = 1.3 },
	] },
	"frozen": { title = "こおりつく", group = 5, layers = [
		{ shape = S.SHARD, facing = F.UPRIGHT, tones = ICE, energy = 1.0, n = 9, arc = [-160, 200], r = [0.30, 0.42], y = [0.32, 0.55], size = [0.30, 0.50], stretch = Vector2(0.9, 1), turn = [-20, 20], delay = [0, 0.3], life = [1.6, 1.8], swell = Vector3(0.1, 0.10, 0.88), pop = 0.1, near = 0.25 },
		{ shape = S.SNOW, tones = FOAM, energy = 1.1, n = 9, even = false, r = [0.4, 0.8], y = [0.2, 1.4], up = [-0.15, 0.1], size = [0.06, 0.11], spin = [-60, 60], delay = [0, 0.7], life = [0.9, 1.2], near = 0.3 },
		{ shape = S.PUFF, tones = FOAM, n = 9, r = 0.35, y = 0.08, out = [0.4, 0.8], drag = 2.0, size = [0.11, 0.18], life = [0.7, 1.0] },
	] },

	# ---- ごほうび
	"coins": { title = "コインがとび出す", group = 6, layers = [
		{ shape = S.COIN, tones = GOLD, energy = 1.05, n = 16, r = 0.12, y = 0.3, out = [0.5, 1.4], up = [3.4, 5.0], pull = FALL, lands = true, size = [0.09, 0.12], delay = [0, 0.3], life = [1.2, 1.5], swell = Vector3(1, 0.01, 0.85) },
		{ shape = S.GLINT, tones = WHITE, energy = 1.3, n = 10, even = false, r = [0.2, 0.9], y = [0.5, 1.6], size = [0.05, 0.10], delay = [0.2, 0.9], life = [0.3, 0.45] },
	] },
	"gem_get": { title = "宝石を手に入れた", group = 6, layers = [
		{ shape = S.FOCUS, ending = E.FADE, tones = GEMS, energy = 1.05, y = 1.65, size = 0.75, form = 0.46, turn = 0, spin = 14, swell = Vector3(0.5, 0.2, 0.8), life = 1.6 },
		{ shape = S.GEM, tones = GEMS, energy = 1.1, y = 1.25, up = 1.3, drag = 3.2, size = 0.27, swell = Vector3(0.1, 0.15, 0.88), pop = 0.2, life = 1.6, near = 0.4 },
		{ shape = S.GLINT, tones = WHITE, energy = 1.35, n = 9, r = 0.42, y = [1.35, 2.0], size = [0.06, 0.12], delay = [0.25, 1.1], life = 0.4, near = 0.5 },
	] },
	"chest_open": { title = "宝箱がひらく", group = 6, layers = [
		{ shape = S.STROKE, facing = F.WAY, tones = GOLD, energy = 1.2, n = 9, arc = [-65, 65], at = Vector3(0, 0.45, -0.8), up = 0.5, round = 0.0, out = [0.05, 0.4], size = [0.5, 0.8], stretch = Vector2(0.09, 1), delay = [0.3, 0.45], life = [0.9, 1.2], swell = Vector3(0.1, 0.35, 0.5) },
		{ shape = S.CHEST, facing = F.UPRIGHT, tones = [Color("ffd966"), Color("f0b43c"), Color("a5522f")], energy = 0.98, at = Vector3(0, 0.36, -0.8), size = 0.42, swell = Vector3(0.6, 0.06, 0.93), pop = 0.12, life = 2.0, near = 0.0 },
		{ shape = S.COIN, tones = GOLD, energy = 1.05, n = 9, at = Vector3(0, 0.45, -0.75), out = [0.3, 0.9], up = [2.4, 3.6], pull = FALL, lands = true, size = [0.08, 0.11], delay = [0.42, 0.7], life = [1.0, 1.2], swell = Vector3(0.5, 0.05, 0.85) },
		{ shape = S.GEM, varied = false, tones = GEMS, energy = 1.05, n = 4, arc = [20, 380], at = Vector3(0, 0.45, -0.75), out = [0.3, 0.8], up = [2.6, 3.4], pull = FALL, lands = true, size = [0.07, 0.10], spin = [-120, 120], delay = [0.45, 0.7], life = [1.0, 1.2], swell = Vector3(0.5, 0.05, 0.85) },
		{ shape = S.GLINT, tones = WHITE, energy = 1.3, n = 8, even = false, r = [0.1, 0.5], at = Vector3(0, 0.6, -0.8), y = [0, 0.9], size = [0.05, 0.09], delay = [0.45, 1.4], life = 0.4 },
	] },
	"key_get": { title = "かぎを手に入れた", group = 6, layers = [
		{ shape = S.RING, ending = E.THIN, tones = GOLD, energy = 1.1, y = 1.70, size = 0.62, form = 0.14, swell = Vector3(0.2, 0.7, 0.3), life = 0.6 },
		{ shape = S.KEY, tones = GOLD, energy = 1.1, y = 1.35, up = 1.1, drag = 3.0, size = 0.40, turn = 24, swell = Vector3(0.1, 0.16, 0.88), pop = 0.2, life = 1.5, near = 0.4 },
		{ shape = S.STAR, tones = WHITE, energy = 1.25, n = 8, r = 0.12, y = 1.70, out = [0.5, 0.9], up = [-0.5, 0.6], drag = 1.8, size = [0.06, 0.11], spin = [-200, 200], delay = 0.1, life = [0.6, 0.9] },
	] },
	"crown": { title = "一等賞のかんむり", group = 6, layers = [
		{ shape = S.CROWN, tones = [Color("ffe27a"), Color("f5a52e"), Color("e0415a")], energy = 1.1, y = 2.0, up = -1.42, drag = 2.2, size = 0.30, swell = Vector3(0.2, 0.15, 0.9), pop = 0.15, life = 1.9, near = 0.3 },
		{ shape = S.SLIP, facing = F.TUMBLE, varied = true, tones = FEAST, n = 22, r = [0.1, 0.4], y = 1.4, out = [0.4, 1.2], up = [0.8, 2.0], pull = Vector3(0, -2.2, 0), drag = 1.2, size = [0.045, 0.07], spin = [-400, 400], delay = [0.3, 0.45], life = [1.1, 1.5] },
		{ shape = S.GLINT, tones = WHITE, energy = 1.3, n = 7, r = 0.34, y = [1.25, 1.7], size = [0.05, 0.10], delay = [0.4, 1.4], life = 0.4, near = 0.35 },
	] },

	# ---- 機械とSF
	"jet": { title = "ジェット噴射", group = 7, endless = true, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 14, r = [0.1, 0.2], y = 0.08, out = [1.2, 2.0], up = [0.0, 0.25], drag = 1.8, size = [0.14, 0.26], delay = [0, 0.9], life = 0.9 },
		{ shape = S.FLAME, facing = F.WAY, tones = [Color("ffffff"), Color("8fe6ff"), Color("3f8cf0")], energy = 1.25, n = 8, arc = [90, 450], r = 0.13, y = 0.5, up = [-1.6, -1.2], size = [0.15, 0.22], stretch = Vector2(0.62, 1.1), delay = [0, 0.3], life = 0.3, swell = Vector3(0.9, 0.1, 0.3) },
	] },
	"portal": { title = "ポータル", group = 7, endless = true, layers = [
		{ shape = S.ORB, facing = F.UPRIGHT, tones = [Color("2a1650"), Color("3d2180"), Color("5a35b8")], energy = 0.9, at = Vector3(0, 1.08, 0), size = 0.92, form = 0.45, life = 4.0, swell = Vector3(1, 0.01, 1), near = -0.5 },
		{ shape = S.SPIRAL, facing = F.UPRIGHT, tones = CYBER, energy = 1.15, at = Vector3(0, 1.08, 0), size = 0.86, form = 2.0, spin = 90, life = 4.0, swell = Vector3(1, 0.01, 1), near = -0.45 },
		{ shape = S.RING, facing = F.UPRIGHT, tones = CYBER, energy = 1.2, at = Vector3(0, 1.08, 0), size = 1.0, form = 0.15, life = 4.0, swell = Vector3(1, 0.01, 1), near = -0.4 },
		{ shape = S.PIXEL, tones = CYBER, energy = 1.2, n = 14, even = false, r = [0.5, 0.8], y = [0.2, 1.7], up = [0.1, 0.5], out = [-0.4, -0.2], size = [0.02, 0.045], delay = [0, 1.4], life = 1.4 },
	] },
	"scan": { title = "スキャン", group = 7, layers = [
		{ shape = S.RING, facing = F.GROUND, tones = CYBER, energy = 1.2, y = 0.05, up = 0.95, size = 0.62, form = 0.13, swell = Vector3(0.6, 0.08, 0.9), life = 1.5 },
		{ shape = S.RING, facing = F.GROUND, tones = CYBER, energy = 1.1, y = 0.05, up = 0.95, size = 0.50, form = 0.05, delay = 0.12, swell = Vector3(0.6, 0.08, 0.9), life = 1.4 },
		{ shape = S.CELLS, facing = F.UPRIGHT, ending = E.THIN, tones = [Color("eaffff90"), Color("4df0e060"), Color("1c93c818")], energy = 1.1, y = 0.66, size = 0.80, stretch = Vector2(0.75, 1), swell = Vector3(0.9, 0.1, 0.6), delay = 0.1, life = 1.4, near = 0.6 },
		{ shape = S.PIXEL, tones = CYBER, energy = 1.2, n = 16, even = false, r = [0.5, 0.75], y = [0.1, 1.3], size = [0.02, 0.04], delay = [0.1, 1.2], life = 0.4 },
	] },
	"lock_on": { title = "ロックオン", group = 7, layers = [
		{ shape = S.RETICLE, ending = E.THIN, tones = SEAL, energy = 1.2, y = 0.7, size = 0.70, turn = -60, spin = 40, swell = Vector3(1.9, 0.3, 0.8), life = 1.5, near = 0.7 },
		{ shape = S.RING, ending = E.THIN, tones = SEAL, energy = 1.1, n = 2, y = 0.7, step = 0.22, delay = 0.45, size = 0.85, form = 0.07, swell = Vector3(0.6, 0.8, 0.2), life = 0.5, near = 0.7 },
	] },
	"gears": { title = "歯車がまわる", group = 7, endless = true, layers = [
		{ shape = S.GEAR, tones = METAL, at = Vector3(-0.36, 1.80, 0), size = 0.38, spin = 60, life = 6.0, swell = Vector3(1, 0.01, 1) },
		{ shape = S.GEAR, tones = GOLD, at = Vector3(0.245, 1.98, 0), size = 0.285, turn = 24, spin = -75, life = 4.8, swell = Vector3(1, 0.01, 1) },
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 3, at = Vector3(0.05, 2.15, 0), up = [0.4, 0.6], size = [0.08, 0.14], delay = [0, 1.0], life = 1.0 },
	] },
	"laser_hit": { title = "レーザーが当たる", group = 7, layers = [
		{ shape = S.STROKE, facing = F.WAY, tones = [Color("ffffff"), Color("ff5f8a"), Color("d81e5a")], energy = 1.3, n = 3, at = Vector3(0, 0.75, 2.2), ahead = 10.0, drag = 3.6, step = 0.12, size = 0.55, stretch = Vector2(0.09, 1), swell = Vector3(0.6, 0.1, 0.8), life = 0.42 },
		{ shape = S.BURST, tones = [Color("ffffff"), Color("ff8fb0"), Color("d81e5a")], energy = 1.25, n = 3, at = Vector3(0, 0.75, 0.3), step = 0.12, delay = 0.22, size = 0.34, turn = [0, 60], swell = Vector3(0.3, 0.3, 0.35), life = 0.3, near = 0.4 },
		{ shape = S.PIXEL, tones = [Color("ffffff"), Color("ff8fb0"), Color("d81e5a")], energy = 1.2, n = 18, arc = [90, 270], at = Vector3(0, 0.75, 0.3), out = [0.8, 2.2], up = [-0.4, 2.2], pull = Vector3(0, -6, 0), size = [0.018, 0.045], delay = [0.22, 0.5], life = [0.35, 0.6] },
	] },

	# ---- 空とお祝い
	"fireworks": { title = "うち上げ花火", group = 8, layers = [
		{ shape = S.STROKE, facing = F.WAY, tones = GOLD, energy = 1.2, y = 0.2, up = 5.2, drag = 2.2, size = 0.20, stretch = Vector2(0.16, 1), life = 0.55, swell = Vector3(0.6, 0.1, 0.7) },
		{ shape = S.STROKE, facing = F.WAY, tones = [Color("fff6cf"), Color("ff7b6b"), Color("e0415a")], energy = 1.25, n = 24, at = Vector3(0, 2.0, 0), out = [2.0, 2.4], up = [-2.4, 2.4], drag = 2.4, pull = Vector3(0, -0.7, 0), size = [0.17, 0.23], stretch = Vector2(0.2, 1), delay = 0.5, life = [0.9, 1.1], swell = Vector3(0.5, 0.1, 0.45) },
		{ shape = S.STROKE, facing = F.WAY, tones = [Color("ffffff"), Color("8fe6ff"), Color("4aa6f0")], energy = 1.25, n = 16, at = Vector3(0, 2.0, 0), out = [1.1, 1.3], up = [-1.3, 1.3], drag = 2.4, pull = Vector3(0, -0.7, 0), size = [0.12, 0.17], stretch = Vector2(0.22, 1), delay = 0.5, life = [0.8, 1.0], swell = Vector3(0.5, 0.1, 0.45) },
		{ shape = S.GLINT, tones = WHITE, energy = 1.3, n = 18, even = false, at = Vector3(0, 2.0, 0), r = [0.3, 0.9], y = [-0.6, 0.6], up = -0.25, size = [0.07, 0.12], delay = [0.95, 1.5], life = 0.4 },
	] },
	"confetti": { title = "クラッカー", group = 8, layers = [
		{ shape = S.BURST, tones = GOLD, energy = 1.2, at = Vector3(0, 0.8, -0.35), size = 0.36, swell = Vector3(0.3, 0.3, 0.35), life = 0.26 },
		{ shape = S.SLIP, facing = F.TUMBLE, varied = true, tones = FEAST, energy = 0.98, n = 36, arc = [-38, 38], at = Vector3(0, 0.8, -0.35), out = [1.4, 3.8], up = [2.4, 5.2], drag = 2.4, pull = Vector3(0, -2.6, 0), wobble = Vector2(0.1, 0.8), lands = true, size = [0.06, 0.095], spin = [-500, 500], life = [1.7, 2.3], swell = Vector3(0.6, 0.05, 0.9) },
		{ shape = S.CLOTH, facing = F.TUMBLE, varied = false, tones = [Color("ff9ad0"), Color("ff6fb0"), Color("d0418a")], n = 5, arc = [-30, 30], at = Vector3(0, 0.8, -0.35), out = [1.4, 3.0], up = [2.6, 4.4], drag = 2.4, pull = Vector3(0, -2.4, 0), size = [0.2, 0.28], stretch = Vector2(1, 0.4), spin = [-200, 200], life = [1.5, 1.9] },
		{ shape = S.STAR, varied = true, tones = FEAST_2, energy = 1.0, n = 12, arc = [-34, 34], at = Vector3(0, 0.8, -0.35), out = [1.4, 3.4], up = [2.2, 4.8], drag = 2.4, pull = Vector3(0, -2.6, 0), size = [0.08, 0.12], spin = [-300, 300], life = [1.3, 1.8] },
	] },
	"butterflies": { title = "ちょうちょ", group = 8, endless = true, layers = [
		{ shape = S.BUTTERFLY, tones = [Color("ffe58a"), Color("f5a52e"), Color("5a3524")], energy = 1.0, n = 3, r = [0.5, 0.9], y = [0.5, 1.2], up = [0.06, 0.2], orbit = 0.7, wobble = Vector2(0.16, 0.5), size = [0.13, 0.19], turn = [-20, 20], delay = [0, 5.0], life = 5.0, swell = Vector3(0.2, 0.08, 0.92) },
		{ shape = S.BUTTERFLY, tones = [Color("c8f0ff"), Color("5fb4f0"), Color("2c4a7a")], energy = 1.0, n = 3, arc = [60, 420], r = [0.6, 1.1], y = [0.6, 1.4], up = [0.05, 0.15], orbit = -0.6, wobble = Vector2(0.18, 0.45), size = [0.12, 0.17], turn = [-20, 20], delay = [0, 5.0], life = 5.0, swell = Vector3(0.2, 0.08, 0.92) },
	] },
	"rainbow": { title = "にじ", group = 8, layers = [
		{ shape = S.RAINBOW, facing = F.UPRIGHT, tones = [Color("ff6b6b"), Color("ffa24a"), Color("ffe066")], energy = 1.05, y = 0.05, size = 1.75, form = 0.79, swell = Vector3(1, 0.3, 0.7), life = 2.4, near = -0.8 },
		{ shape = S.RAINBOW, facing = F.UPRIGHT, tones = [Color("7be07a"), Color("5fb4f0"), Color("a98bff")], energy = 1.05, y = 0.05, size = 1.425, form = 0.75, swell = Vector3(1, 0.3, 0.7), life = 2.4, near = -0.8 },
		{ shape = S.PUFF, tones = [Color("ffffff"), Color("f0f3fa"), Color("c9d3e6")], energy = 1.0, n = 2, r = 1.42, y = 0.16, size = [0.34, 0.38], delay = [0, 0.3], life = [2.0, 2.3], swell = Vector3(0.2, 0.15, 0.85) },
		{ shape = S.PUFF, tones = [Color("ffffff"), Color("f0f3fa"), Color("c9d3e6")], energy = 1.0, n = 2, r = 1.80, y = 0.11, size = [0.22, 0.26], delay = 0.15, life = 2.1, swell = Vector3(0.2, 0.15, 0.85) },
	] },
	"shooting_star": { title = "ながれ星", group = 8, layers = [
		{ shape = S.STROKE, facing = F.WAY, tones = GOLD, energy = 1.2, at = Vector3(0, 2.55, 1.9), ahead = 3.4, up = -1.1, size = 0.62, stretch = Vector2(0.10, 1), life = 1.1, swell = Vector3(0.2, 0.25, 0.75) },
		{ shape = S.STAR, tones = GOLD, energy = 1.25, at = Vector3(0, 2.38, 1.35), ahead = 3.4, up = -1.1, size = 0.19, spin = 260, life = 1.1, swell = Vector3(0.2, 0.2, 0.75), near = 0.3 },
		{ shape = S.GLINT, tones = WHITE, energy = 1.3, n = 14, arc = [0, 0], at = Vector3(0, 2.3, 1.4), r = 0.0, ahead = [0.2, 3.0], up = [-1.1, -0.1], drag = 0.4, size = [0.04, 0.09], delay = [0.1, 0.8], life = [0.5, 0.8] },
	] },
}
