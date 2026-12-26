class_name ToonFxTownBook
## What every toon effect is made of. A new effect is a new entry here; no code and no picture is needed.
##
## An effect: title, group, layers, and endless if it goes on until stop(). A layer, numbers in metres, seconds and degrees,
## [from, to] for a span out of which every particle takes its own:
##   shape, facing, ending, tones [light, middle, dark], varied, energy (0 lit by the dusk, 1 and more shining)
##   n, arc and even (where on the circle; 0 is ahead), stray, at, r, y      where they start
##   out, round, up, ahead, pull, drag, orbit, wobble, lands                 how they move
##   size, stretch, swell [at first, full by, ends from], pop, form, turn, spin, delay, step, life

const S := ToonFxPack.Shape
const F := ToonFxPack.Facing
const E := ToonFxPack.Ending

const DUST: Array[Color] = [Color("e8cfae"), Color("c9a883"), Color("9a7a62")]
const SMOKE: Array[Color] = [Color("f3ece6"), Color("cfc7cd"), Color("948d9f")]
const STEAM: Array[Color] = [Color("ffffff"), Color("ece6e6"), Color("c4bcc8")]
const STORM: Array[Color] = [Color("918c8a"), Color("6a6664"), Color("484645")]
const GOLD: Array[Color] = [Color("fff6cf"), Color("ffc94f"), Color("f08a2c")]
const WHITE: Array[Color] = [Color("ffffff"), Color("fff1d8"), Color("ffd9a0")]
const PAPER: Array[Color] = [Color("fffaf0"), Color("ece2d2"), Color("b9aa9a")]
const STRAW: Array[Color] = [Color("f2d78f"), Color("cda259"), Color("8c6635")]
const LEAVES: Array[Color] = [Color("9ccb55"), Color("5f9a3f"), Color("35662f")]
const AUTUMN: Array[Color] = [Color("e9b04a"), Color("d9692f"), Color("a8372c")]
const WATER: Array[Color] = [Color("eafcff"), Color("8fd6ea"), Color("4a93c4")]
const SKY: Array[Color] = [Color("ffffff"), Color("c8ecf6"), Color("86c4de")]
const ROSE: Array[Color] = [Color("ffe3e6"), Color("ff8fa3"), Color("d9506e")]
const RED: Array[Color] = [Color("fff0e0"), Color("e8492f"), Color("9c2626")]
const FOXFIRE: Array[Color] = [Color("f2fffb"), Color("6fe3d6"), Color("2f8fc0")]
const SHADE: Array[Color] = [Color("7c6bb0"), Color("4b3d80"), Color("2a2250")]
const FEAST: Array[Color] = [Color("e8492f"), Color("ffc94f"), Color("3e9da6")]
const FEAST_PALE: Array[Color] = [Color("fffaf0"), Color("ff8fa3"), Color("86ac4c")]

const DOWN := Vector3(0, -9.0, 0)

const GROUPS: Array[String] = ["動き", "変身", "気持ち", "なかよし・発見", "縄とエリア", "遊び", "町の空気"]

const ALL := {
	# ---- 動き
	"step": { title = "歩きの土ぼこり", group = 0, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 3, arc = [120, 240], r = 0.05, y = 0.05, out = [0.3, 0.6], up = [0.1, 0.3], drag = 3.0, size = [0.07, 0.12], life = [0.35, 0.5] },
	] },
	"run": { title = "走りの土ぼこり", group = 0, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 6, arc = [130, 230], r = 0.08, y = [0.05, 0.12], out = [0.8, 1.8], up = [0.3, 0.8], drag = 3.2, size = [0.12, 0.22], delay = [0, 0.08], life = [0.45, 0.7], spin = [-60, 60] },
		{ shape = S.STROKE, facing = F.WAY, tones = DUST, n = 4, arc = [140, 220], y = 0.04, out = [2.0, 3.2], up = [0.8, 1.6], pull = DOWN, size = [0.07, 0.11], stretch = Vector2(0.3, 1), life = [0.2, 0.32] },
	] },
	"jump": { title = "ジャンプ", group = 0, layers = [
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = DUST, y = 0.04, size = 0.62, swell = Vector3(0.2, 0.7, 0.25), form = 0.24, life = 0.42 },
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 7, r = 0.12, y = 0.07, out = [0.8, 1.2], up = [0.1, 0.4], drag = 3.5, size = [0.10, 0.17], life = [0.4, 0.6] },
		{ shape = S.STROKE, facing = F.WAY, tones = WHITE, n = 6, r = 0.24, y = 0.15, up = [2.6, 4.0], drag = 4.0, size = [0.16, 0.26], stretch = Vector2(0.10, 1), life = [0.24, 0.36] },
	] },
	"double_jump": { title = "2段ジャンプ", group = 0, layers = [
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = SKY, energy = 1.0, n = 2, step = 0.08, size = [0.55, 0.8], swell = Vector3(0.15, 0.8, 0.2), form = 0.22, life = 0.45 },
		{ shape = S.PUFF, tones = STEAM, n = 8, r = 0.16, out = [1.0, 1.4], up = [-0.8, -0.3], drag = 4.0, size = [0.09, 0.14], life = [0.35, 0.5] },
		{ shape = S.GLINT, tones = WHITE, energy = 1.3, n = 5, r = 0.35, out = [0.6, 1.2], up = [-0.6, 0.4], drag = 2.0, size = [0.07, 0.12], delay = [0.02, 0.12], life = [0.3, 0.45] },
	] },
	"land_soft": { title = "着地（ふつう）", group = 0, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 9, r = 0.16, y = 0.07, out = [1.0, 1.6], up = [0.1, 0.3], drag = 3.6, size = [0.12, 0.19], life = [0.45, 0.65] },
	] },
	"land_heavy": { title = "着地（高い所から）", group = 0, layers = [
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = PAPER, y = 0.04, size = 1.7, swell = Vector3(0.12, 0.8, 0.15), form = 0.16, life = 0.5 },
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 16, r = 0.25, y = 0.12, out = [2.4, 4.0], up = [0.3, 0.9], drag = 3.4, size = [0.22, 0.38], life = [0.6, 0.95], spin = [-40, 40] },
		{ shape = S.STROKE, facing = F.WAY, tones = DUST, n = 12, stray = [-14, 14], r = 0.3, y = 0.05, out = [2.0, 3.4], up = [2.2, 3.6], pull = DOWN, size = [0.08, 0.13], stretch = Vector2(0.35, 1), life = [0.35, 0.55] },
	] },
	"brake": { title = "急ブレーキ", group = 0, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 14, arc = [-38, 38], even = false, r = [0.1, 0.4], y = 0.1, out = [1.6, 3.6], up = [0.3, 1.2], drag = 3.2, size = [0.16, 0.30], delay = [0, 0.22], life = [0.5, 0.8] },
		{ shape = S.STROKE, facing = F.WAY, tones = GOLD, energy = 1.2, n = 9, arc = [-30, 30], even = false, y = 0.04, out = [2.5, 4.5], up = [1.0, 2.6], pull = DOWN, size = [0.07, 0.12], stretch = Vector2(0.22, 1), delay = [0, 0.18], life = [0.22, 0.36] },
	] },
	"wall_kick": { title = "壁けり", group = 0, layers = [
		{ shape = S.STAR, tones = GOLD, energy = 1.1, at = Vector3(0, 0.55, 0), size = 0.36, swell = Vector3(0.2, 0.35, 0.5), pop = 0.25, spin = 90, life = 0.32 },
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, at = Vector3(0, 0.55, 0), n = 8, out = [0.7, 1.4], up = [-0.8, 0.8], drag = 3.5, size = [0.10, 0.18], life = [0.35, 0.55] },
		{ shape = S.STROKE, facing = F.WAY, tones = WHITE, energy = 1.0, at = Vector3(0, 0.55, 0), n = 7, out = [2.0, 3.0], up = [-1.8, 1.8], drag = 5.0, size = [0.12, 0.2], stretch = Vector2(0.14, 1), life = [0.2, 0.3] },
	] },
	"wind": { title = "速く走る風", group = 0, endless = true, layers = [
		{ shape = S.GUST, facing = F.UPRIGHT, tones = SKY, energy = 0.95, n = 5, even = true, arc = [0, 360], r = [0.4, 0.9], y = [0.3, 1.3], ahead = -1.4, size = [0.45, 0.75], swell = Vector3(1, 0.01, 1), delay = [0, 1.0], life = [0.8, 1.0], near = 0.0 },
		{ shape = S.STROKE, facing = F.WAY, tones = WHITE, energy = 0.9, n = 10, even = false, r = [0.3, 0.8], y = [0.1, 1.4], at = Vector3(0, 0, -0.8), ahead = [-6.0, -4.0], size = [0.3, 0.5], stretch = Vector2(0.035, 1), delay = [0, 0.4], life = [0.3, 0.42] },
	] },
	"splash": { title = "水たまり", group = 0, layers = [
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = SKY, energy = 0.9, y = 0.03, n = 3, step = 0.12, size = [0.5, 0.95], swell = Vector3(0.1, 0.95, 0.2), form = 0.10, life = 0.75 },
		{ shape = S.DROP, facing = F.WAY, tones = WATER, energy = 0.9, n = 14, stray = [-10, 10], r = 0.12, y = 0.05, out = [0.7, 1.5], up = [2.2, 3.6], pull = DOWN, size = [0.08, 0.14], life = [0.45, 0.72] },
	] },
	"leaves_kicked": { title = "落ち葉をけちらす", group = 0, layers = [
		{ shape = S.LEAF, facing = F.TUMBLE, varied = true, tones = AUTUMN, energy = 0.8, n = 18, even = false, r = [0.05, 0.35], y = 0.04, out = [0.6, 2.0], up = [1.6, 3.2], pull = Vector3(0, -3.2, 0), drag = 1.2, wobble = Vector2(0.12, 0.8), lands = true, size = [0.12, 0.18], spin = [-420, 420], swell = Vector3(1, 0.01, 0.8), life = [1.2, 1.9] },
	] },
	"drift": { title = "曲がり角のけむり", group = 0, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 15, arc = [60, 170], even = true, r = [0.3, 0.5], y = 0.12, out = [1.2, 2.8], up = [0.2, 0.9], round = 1.4, drag = 2.6, size = [0.18, 0.34], step = 0.022, life = [0.55, 0.9] },
		{ shape = S.STROKE, facing = F.WAY, tones = GOLD, energy = 1.2, n = 10, arc = [70, 160], r = 0.35, y = 0.04, out = [2.4, 4.2], up = [0.8, 2.0], round = 1.5, pull = DOWN, size = [0.07, 0.12], stretch = Vector2(0.2, 1), step = 0.03, life = [0.22, 0.34] },
	] },
	# ---- 変身
	"change": { title = "変身（共通）", group = 1, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 24, r = 0.12, y = [0.1, 1.25], out = [1.3, 2.4], up = [-0.1, 0.5], drag = 3.6, size = [0.28, 0.46], life = [0.6, 0.95], spin = [-30, 30], swell = Vector3(0.5, 0.2, 0.35) },
		{ shape = S.STAR, tones = GOLD, energy = 1.2, n = 7, r = 0.3, y = [0.4, 1.1], out = [1.8, 2.8], up = [0.4, 1.6], pull = Vector3(0, -3, 0), drag = 1.6, size = [0.08, 0.14], spin = [-300, 300], delay = 0.05, life = [0.6, 0.9] },
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 4, r = 0.08, y = [0.35, 0.95], out = 0.3, drag = 3.0, size = [0.46, 0.54], delay = 0, life = [0.55, 0.7], swell = Vector3(0.5, 0.2, 0.3), near = 0.5 },
	] },
	"change_kooni": { title = "変身：小鬼", group = 1, layers = [
		{ shape = S.FLAME, facing = F.UPRIGHT, tones = [Color("fff2b0"), Color("ff9a3c"), Color("e0402a")], energy = 1.15, n = 10, r = 0.42, y = 0.42, up = [0.2, 0.6], size = [0.36, 0.52], step = 0.03, life = [0.6, 0.8], swell = Vector3(0.2, 0.3, 0.5) },
		{ shape = S.STAR, varied = true, tones = [Color("ffe08a"), Color("ff9a3c"), Color("e8492f")], energy = 1.1, n = 8, y = 0.6, out = [1.6, 2.4], up = [1.0, 2.4], pull = Vector3(0, -5, 0), size = [0.07, 0.12], spin = [-360, 360], delay = 0.25, life = [0.5, 0.8] },
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 18, r = 0.12, y = [0.1, 1.25], out = [1.0, 1.8], drag = 3.0, size = [0.25, 0.38], delay = 0.22, life = [0.6, 0.85] },
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 4, r = 0.08, y = [0.35, 0.95], out = 0.3, drag = 3.0, size = [0.46, 0.54], delay = 0.22, life = [0.55, 0.7], swell = Vector3(0.5, 0.2, 0.3), near = 0.5 },
	] },
	"change_chochin": { title = "変身：ちょうちん", group = 1, layers = [
		{ shape = S.ORB, ending = E.FADE, tones = [Color("ffe9a8ff"), Color("ffb450a0"), Color("ff8a3050")], energy = 1.1, at = Vector3(0, 0.65, 0), size = 1.0, swell = Vector3(0.1, 0.4, 0.55), form = 0.30, pop = 0.15, life = 0.9 },
		{ shape = S.LANTERN, tones = [Color("fff0b8"), Color("ff9d42"), Color("8c2a20")], energy = 1.1, n = 8, r = 0.35, y = [0.3, 0.7], out = 0.5, up = [0.5, 1.1], drag = 1.0, orbit = 1.8, size = [0.12, 0.18], swell = Vector3(0.1, 0.25, 0.7), delay = [0, 0.2], life = [0.9, 1.2] },
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 18, r = 0.12, y = [0.1, 1.25], out = [1.1, 1.8], drag = 3.2, size = [0.24, 0.38], life = [0.5, 0.75] },
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 4, r = 0.08, y = [0.35, 0.95], out = 0.3, drag = 3.0, size = [0.46, 0.54], delay = 0, life = [0.55, 0.7], swell = Vector3(0.5, 0.2, 0.3), near = 0.5 },
	] },
	"change_ittan": { title = "変身：一反木綿", group = 1, layers = [
		{ shape = S.CLOTH, facing = F.UPRIGHT, tones = PAPER, n = 6, r = 0.45, y = [0.15, 1.2], up = 0.35, orbit = 5.0, size = [0.45, 0.62], swell = Vector3(0.1, 0.3, 0.6), step = 0.05, life = [0.8, 1.0], turn = [-14, 14], near = 0.0 },
		{ shape = S.PUFF, ending = E.HOLES, tones = STEAM, n = 18, r = 0.12, y = [0.1, 1.25], out = [0.9, 1.5], drag = 3.0, size = [0.24, 0.38], delay = 0.3, life = [0.5, 0.75] },
		{ shape = S.SLIP, facing = F.TUMBLE, tones = PAPER, n = 10, r = 0.2, y = [0.4, 1.2], out = [0.8, 1.6], up = [0.6, 1.4], pull = Vector3(0, -2.4, 0), drag = 1.2, size = [0.06, 0.10], spin = [-360, 360], delay = 0.3, life = [0.8, 1.2], wobble = Vector2(0.1, 0.8) },
		{ shape = S.PUFF, ending = E.HOLES, tones = STEAM, n = 4, r = 0.08, y = [0.35, 0.95], out = 0.3, drag = 3.0, size = [0.46, 0.54], delay = 0.3, life = [0.55, 0.7], swell = Vector3(0.5, 0.2, 0.3), near = 0.5 },
	] },
	"change_slime": { title = "変身：スライム", group = 1, layers = [
		{ shape = S.BLOB, tones = [Color("f0fff6"), Color("7ed6a8"), Color("3fa583")], n = 24, r = 0.12, y = [0.1, 1.15], out = [0.9, 1.8], up = [0.8, 2.2], pull = Vector3(0, -6, 0), drag = 0.8, lands = true, size = [0.10, 0.24], swell = Vector3(0.3, 0.2, 0.6), life = [0.6, 0.95], pop = 0.2 },
		{ shape = S.SPLASH, facing = F.GROUND, tones = [Color("c8f5dc"), Color("7ed6a8"), Color("3fa583")], y = 0.03, size = 0.95, swell = Vector3(0.1, 0.35, 0.5), pop = 0.12, life = 1.0, delay = 0.08 },
	] },
	"change_human": { title = "変身：人の子", group = 1, layers = [
		{ shape = S.FLOWER, varied = true, tones = [Color("fff6dc"), Color("ffc65a"), Color("8fd0de")], energy = 0.95, n = 14, r = 0.45, y = [0.05, 1.2], up = [0.2, 0.5], orbit = 2.6, size = [0.09, 0.15], spin = [-160, 160], swell = Vector3(0.1, 0.25, 0.7), step = 0.03, life = [0.7, 0.9] },
		{ shape = S.PUFF, ending = E.HOLES, tones = STEAM, n = 20, r = 0.12, y = [0.1, 1.25], out = [1.0, 1.8], drag = 3.4, size = [0.22, 0.36], delay = 0.12, life = [0.55, 0.8] },
		{ shape = S.PUFF, ending = E.HOLES, tones = STEAM, n = 4, r = 0.08, y = [0.35, 0.95], out = 0.3, drag = 3.0, size = [0.46, 0.54], delay = 0.12, life = [0.55, 0.7], swell = Vector3(0.5, 0.2, 0.3), near = 0.5 },
	] },
	"change_karakasa": { title = "変身：からかさ", group = 1, layers = [
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = WATER, energy = 0.9, y = 0.03, n = 3, step = 0.12, size = [0.5, 0.95], swell = Vector3(0.1, 0.9, 0.2), form = 0.10, life = 0.8 },
		{ shape = S.DROP, facing = F.WAY, tones = WATER, energy = 0.9, n = 20, r = 0.45, y = 1.15, out = [1.3, 1.7], up = 0.6, round = 1.2, pull = Vector3(0, -7, 0), lands = true, size = [0.08, 0.13], step = 0.012, delay = 0.18, life = [0.55, 0.7] },
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 20, r = 0.12, y = [0.1, 1.3], out = [1.0, 1.7], drag = 3.4, size = [0.24, 0.38], life = [0.5, 0.75] },
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 4, r = 0.08, y = [0.35, 0.95], out = 0.3, drag = 3.0, size = [0.46, 0.54], delay = 0, life = [0.55, 0.7], swell = Vector3(0.5, 0.2, 0.3), near = 0.5 },
	] },
	"change_tanuki": { title = "変身：たぬき", group = 1, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 22, r = 0.12, y = [0.1, 1.25], out = [1.2, 2.2], drag = 3.6, size = [0.28, 0.44], delay = 0.28, life = [0.6, 0.9], swell = Vector3(0.5, 0.2, 0.35) },
		{ shape = S.LEAF, tones = LEAVES, at = Vector3(0, 1.45, 0), size = 0.24, turn = -20, spin = 60, swell = Vector3(0.1, 0.3, 0.85), pop = 0.3, life = 0.42 },
		{ shape = S.LEAF, facing = F.TUMBLE, varied = true, tones = LEAVES, energy = 0.8, n = 12, r = 0.15, y = [0.5, 1.2], out = [0.9, 1.8], up = [1.2, 2.4], pull = Vector3(0, -3, 0), drag = 1.2, lands = true, wobble = Vector2(0.14, 0.7), size = [0.11, 0.17], spin = [-300, 300], delay = 0.32, life = [1.0, 1.5] },
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 4, r = 0.08, y = [0.35, 0.95], out = 0.3, drag = 3.0, size = [0.46, 0.54], delay = 0.28, life = [0.55, 0.7], swell = Vector3(0.5, 0.2, 0.3), near = 0.5 },
	] },
	"change_zori": { title = "変身：ぞうり", group = 1, layers = [
		{ shape = S.SANDAL, facing = F.GROUND, tones = STRAW, energy = 0.9, n = 8, r = 0.72, y = 0.03, size = 0.24, swell = Vector3(0.3, 0.12, 0.75), pop = 0.3, step = 0.07, life = 0.65 },
		{ shape = S.STROKE, facing = F.TUMBLE, varied = true, tones = STRAW, energy = 0.9, n = 24, r = 0.1, y = [0.2, 1.0], out = [0.9, 2.0], up = [0.8, 2.2], pull = Vector3(0, -5, 0), drag = 0.8, lands = true, size = [0.16, 0.26], stretch = Vector2(0.14, 1), spin = [-400, 400], delay = 0.42, life = [0.7, 1.0] },
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 20, r = 0.12, y = [0.1, 1.25], out = [1.0, 1.8], drag = 3.4, size = [0.24, 0.38], delay = 0.40, life = [0.5, 0.75] },
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 4, r = 0.08, y = [0.35, 0.95], out = 0.3, drag = 3.0, size = [0.46, 0.54], delay = 0.4, life = [0.55, 0.7], swell = Vector3(0.5, 0.2, 0.3), near = 0.5 },
	] },
	"change_neko": { title = "変身：ねこまた", group = 1, layers = [
		{ shape = S.FLAME, facing = F.UPRIGHT, tones = FOXFIRE, energy = 1.15, n = 2, r = 0.62, y = 0.65, arc = [90, 450], orbit = 6.0, up = 0.35, size = 0.30, swell = Vector3(0.1, 0.2, 0.75), life = 0.95 },
		{ shape = S.PAW, tones = ROSE, energy = 0.9, n = 7, r = 0.75, y = [0.35, 1.3], up = 0.2, size = [0.11, 0.16], turn = [-25, 25], swell = Vector3(0.2, 0.2, 0.7), pop = 0.35, step = 0.06, delay = 0.3, life = 0.55 },
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 20, r = 0.12, y = [0.1, 1.25], out = [1.0, 1.7], drag = 3.4, size = [0.24, 0.38], delay = 0.18, life = [0.55, 0.8] },
		{ shape = S.PUFF, ending = E.HOLES, tones = SMOKE, n = 4, r = 0.08, y = [0.35, 0.95], out = 0.3, drag = 3.0, size = [0.46, 0.54], delay = 0.18, life = [0.55, 0.7], swell = Vector3(0.5, 0.2, 0.3), near = 0.5 },
	] },
	"change_nue": { title = "変身：鵺（雲だけ）", group = 1, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = STORM, n = 26, r = [0.5, 0.9], y = [0.1, 1.5], out = [0.5, 1.3], orbit = 2.4, drag = 2.4, size = [0.38, 0.62], delay = [0, 0.25], life = [0.8, 1.2], swell = Vector3(0.2, 0.3, 0.45) },
		{ shape = S.SPIRAL, facing = F.GROUND, ending = E.THIN, tones = STORM, y = 0.05, size = 1.9, spin = 260, swell = Vector3(0.3, 0.5, 0.35), form = 1.5, life = 1.1 },
	] },
	# ---- 気持ち
	"surprise": { title = "びっくり", group = 2, layers = [
		{ shape = S.BANG, tones = [Color("ffd23c"), Color("ffd23c"), Color("7a2a1c")], energy = 1.0, at = Vector3(0, 1.62, 0), size = 0.24, turn = -8, swell = Vector3(0.2, 0.18, 0.85), pop = 0.35, life = 0.9 },
		{ shape = S.STROKE, facing = F.WAY, tones = WHITE, energy = 1.0, at = Vector3(0, 1.25, 0), n = 2, arc = [0, 360], r = 0.22, out = 0.7, up = 0.9, drag = 4.0, size = 0.10, stretch = Vector2(0.28, 1), life = 0.35 },
	] },
	"wonder": { title = "はてな", group = 2, layers = [
		{ shape = S.QUESTION, tones = [Color("bff0ff"), Color("bff0ff"), Color("27507c")], energy = 1.0, at = Vector3(0, 1.62, 0), up = 0.06, size = 0.24, turn = 10, spin = -14, swell = Vector3(0.2, 0.2, 0.85), pop = 0.25, life = 1.1 },
	] },
	"song": { title = "ごきげん（おんぷ）", group = 2, endless = true, layers = [
		{ shape = S.NOTE, varied = false, tones = [Color("ffd98a"), Color("ff9d5c"), Color("ff9d5c")], energy = 1.0, n = 4, r = 0.34, y = 1.05, up = 0.55, wobble = Vector2(0.09, 0.8), size = [0.12, 0.17], turn = [-14, 14], swell = Vector3(0.1, 0.25, 0.7), step = 0.4, life = 1.6 },
	] },
	"sweat": { title = "あせあせ", group = 2, endless = true, layers = [
		{ shape = S.DROP, facing = F.WAY, tones = WATER, energy = 1.0, n = 6, arc = [50, 410], r = 0.24, y = 1.08, out = [0.7, 1.0], up = [0.9, 1.3], pull = Vector3(0, -4.5, 0), size = [0.08, 0.12], swell = Vector3(0.3, 0.2, 0.75), step = 0.11, life = 0.66 },
	] },
	"angry": { title = "ぷんぷん", group = 2, endless = true, layers = [
		{ shape = S.ANGER, tones = RED, energy = 1.0, at = Vector3(0.22, 1.30, 0), size = 0.17, swell = Vector3(0.6, 0.3, 0.7), pop = 0.4, life = 0.7 },
		{ shape = S.PUFF, tones = STEAM, n = 4, arc = [90, 450], r = 0.22, y = 1.12, out = [0.6, 0.9], up = 0.5, drag = 2.0, size = [0.06, 0.09], step = 0.17, life = 0.7 },
	] },
	"sleepy": { title = "うとうと", group = 2, endless = true, layers = [
		{ shape = S.ZED, tones = [Color("d9d2ff"), Color("d9d2ff"), Color("5a5296")], energy = 1.0, n = 3, arc = [80, 100], r = 0.2, y = 1.15, out = 0.16, up = 0.32, wobble = Vector2(0.05, 0.4), size = [0.09, 0.15], swell = Vector3(0.2, 0.6, 0.8), step = 0.7, life = 2.1 },
	] },
	"idea": { title = "ひらめき", group = 2, layers = [
		{ shape = S.BULB, ending = E.SHRINK, tones = [Color("fff0a0"), Color("f0a030"), Color("cfc7cd")], energy = 1.1, at = Vector3(0, 1.62, 0), size = 0.25, swell = Vector3(0.1, 0.2, 0.85), pop = 0.4, life = 1.0 },
		{ shape = S.GLINT, tones = WHITE, energy = 1.3, n = 5, at = Vector3(0, 1.62, 0), r = [0.30, 0.42], y = [-0.10, 0.28], size = [0.08, 0.14], delay = [0.12, 0.4], life = [0.3, 0.5] },
	] },
	"gloomy": { title = "しょんぼり", group = 2, endless = true, layers = [
		{ shape = S.SPIRAL, tones = [Color("a79fd0"), Color("8076b4"), Color("5a5296")], energy = 0.9, at = Vector3(0, 1.48, 0), size = 0.17, spin = -150, swell = Vector3(1, 0.01, 1), form = 1.2, life = 2.4, ending = E.SHRINK },
		{ shape = S.STROKE, facing = F.WAY, tones = [Color("a79fd0"), Color("8076b4"), Color("5a5296")], energy = 0.8, n = 5, r = [0.1, 0.26], y = 1.42, up = -0.28, size = [0.10, 0.16], stretch = Vector2(0.10, 1), delay = [0, 0.8], life = [0.8, 1.0] },
	] },
	# ---- なかよし・発見
	"friend": { title = "なかよくなった", group = 3, layers = [
		{ shape = S.HEART, tones = [Color("ffffff"), Color("ff8fa3"), Color("ff8fa3")], energy = 1.0, at = Vector3(0, 1.55, 0), up = 0.15, size = 0.30, swell = Vector3(0.1, 0.16, 0.8), pop = 0.35, life = 1.5 },
		{ shape = S.FLOWER, varied = false, tones = [Color("fff6dc"), Color("ffc65a"), Color("e8662f")], n = 16, r = 0.2, y = [0.6, 1.0], out = [1.0, 1.7], up = [1.6, 2.6], pull = Vector3(0, -2.6, 0), drag = 1.3, wobble = Vector2(0.10, 0.5), lands = true, size = [0.08, 0.15], spin = [-160, 160], swell = Vector3(0.1, 0.12, 0.75), delay = 0.1, life = [1.3, 1.8] },
		{ shape = S.HEART, tones = ROSE, energy = 0.95, n = 7, r = 0.4, y = [0.5, 1.1], out = 0.3, up = [0.5, 0.9], wobble = Vector2(0.08, 0.6), size = [0.07, 0.12], delay = [0.2, 0.7], life = [0.8, 1.1] },
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = ROSE, energy = 0.95, y = 0.04, n = 2, step = 0.16, size = [1.0, 1.35], swell = Vector3(0.1, 0.8, 0.2), form = 0.12, life = 0.8 },
	] },
	"bond": { title = "手をつないで輪になる", group = 3, endless = true, layers = [
		{ shape = S.HEART, tones = ROSE, energy = 0.95, n = 8, r = 0.85, y = [0.5, 0.9], up = 0.12, orbit = 1.2, size = 0.09, swell = Vector3(0.1, 0.2, 0.8), step = 0.25, life = 2.0 },
		{ shape = S.ORB, tones = [Color("fff6cf"), Color("ffd27090"), Color("ffb45040")], energy = 1.05, n = 24, r = 0.85, y = 0.35, orbit = 1.2, wobble = Vector2(0.03, 0.6), size = [0.04, 0.07], form = 0.4, step = 0.08, life = 2.0 },
	] },
	"place_found": { title = "場所をみつけた", group = 3, layers = [
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = GOLD, energy = 1.05, y = 0.04, n = 3, step = 0.18, size = [1.1, 2.0], swell = Vector3(0.05, 0.9, 0.2), form = 0.09, life = 1.0 },
		{ shape = S.STROKE, facing = F.WAY, tones = GOLD, energy = 1.1, n = 16, r = [0.7, 1.1], y = 0.0, up = [1.2, 2.2], drag = 0.8, size = [0.22, 0.40], stretch = Vector2(0.06, 1), delay = [0, 0.4], life = [0.6, 0.9] },
		{ shape = S.GLINT, tones = WHITE, energy = 1.3, n = 14, r = [0.4, 1.1], y = [0.3, 1.7], up = [0.2, 0.5], size = [0.07, 0.14], delay = [0.15, 0.9], life = [0.4, 0.6] },
	] },
	"picked_up": { title = "ひろった", group = 3, layers = [
		{ shape = S.GLINT, tones = WHITE, energy = 1.35, at = Vector3(0, 0.45, 0), size = 0.42, near = 0.5, turn = 0, spin = 50, swell = Vector3(0.1, 0.3, 0.45), life = 0.5 },
		{ shape = S.STAR, tones = GOLD, energy = 1.1, at = Vector3(0, 0.45, 0), n = 8, r = 0.25, out = [1.1, 1.5], up = [0.6, 1.6], pull = Vector3(0, -4, 0), drag = 1.2, size = [0.06, 0.09], spin = [-300, 300], life = [0.5, 0.75] },
		{ shape = S.RING, ending = E.THIN, tones = GOLD, energy = 1.05, at = Vector3(0, 0.45, 0), size = 0.55, swell = Vector3(0.1, 0.9, 0.2), form = 0.12, life = 0.45 },
	] },
	"glint": { title = "ひろえる物のきらめき", group = 3, endless = true, layers = [
		{ shape = S.GLINT, tones = WHITE, energy = 1.3, n = 4, r = [0.05, 0.2], y = [0.1, 0.45], size = [0.07, 0.14], spin = 40, step = 0.45, life = 0.6, delay = 0.0, swell = Vector3(0.1, 0.4, 0.45) },
	] },
	"errand_done": { title = "頼まれごと達成（花丸）", group = 3, layers = [
		{ shape = S.HANAMARU, ending = E.FADE, tones = [Color("ff5a3c"), Color("ff5a3c"), Color("ff5a3c")], energy = 1.0, at = Vector3(0, 1.95, 0), size = 0.52, turn = -8, swell = Vector3(0.95, 0.05, 0.85), life = 1.8 },
		{ shape = S.SLIP, facing = F.TUMBLE, varied = true, tones = FEAST, energy = 0.9, n = 16, at = Vector3(0, 1.9, 0), out = [0.8, 1.7], up = [0.6, 1.9], pull = Vector3(0, -2.6, 0), drag = 1.3, lands = true, wobble = Vector2(0.10, 0.7), size = [0.07, 0.11], spin = [-420, 420], delay = 0.8, life = [1.2, 1.6] },
	] },
	"form_won": { title = "新しい姿をもらった", group = 3, layers = [
		{ shape = S.ORB, tones = [Color("fffbe6"), Color("ffe08aa0"), Color("ffc04a50")], energy = 1.15, n = 12, r = 1.5, y = [0.2, 1.6], out = -1.55, orbit = 2.2, size = [0.08, 0.13], form = 0.4, step = 0.03, life = 0.9, swell = Vector3(0.2, 0.3, 0.8) },
		{ shape = S.GLINT, tones = WHITE, energy = 1.35, at = Vector3(0, 0.75, 0), size = 1.1, near = 0.5, delay = 1.1, spin = 40, swell = Vector3(0.05, 0.25, 0.4), life = 0.6 },
		{ shape = S.STAR, varied = true, tones = [Color("fff0b0"), Color("ffc94f"), Color("ff9d5c")], energy = 1.1, n = 16, y = 0.75, out = [1.4, 2.6], up = [0.8, 2.6], pull = Vector3(0, -4, 0), drag = 1.0, lands = true, size = [0.07, 0.13], spin = [-300, 300], delay = 1.2, life = [0.8, 1.2] },
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = GOLD, energy = 1.1, y = 0.04, size = 1.8, swell = Vector3(0.05, 0.9, 0.2), form = 0.12, delay = 1.15, life = 0.8 },
	] },
	# ---- 縄とエリア
	"rope_undone": { title = "縄がほどける", group = 4, layers = [
		{ shape = S.STROKE, facing = F.TUMBLE, varied = true, tones = STRAW, energy = 0.85, n = 50, even = false, r = [0, 1.1], y = [1.5, 1.9], out = [0.1, 0.9], up = [0.4, 1.6], pull = Vector3(0, -4.2, 0), drag = 0.8, lands = true, size = [0.16, 0.30], stretch = Vector2(0.13, 1), spin = [-360, 360], delay = [0, 0.35], life = [1.2, 1.8], swell = Vector3(0.6, 0.1, 0.8) },
		{ shape = S.SHIDE, facing = F.TUMBLE, tones = PAPER, energy = 0.85, n = 7, r = [0.3, 1.1], y = [1.3, 1.7], out = [0.1, 0.5], up = [0.2, 0.8], pull = Vector3(0, -1.5, 0), drag = 0.8, lands = true, wobble = Vector2(0.18, 0.6), size = [0.20, 0.27], spin = [-90, 90], delay = [0.05, 0.3], life = [1.7, 2.2], swell = Vector3(0.8, 0.1, 0.85) },
		{ shape = S.GLINT, tones = WHITE, energy = 1.3, n = 10, r = [0.1, 1.1], y = [1.3, 1.9], size = [0.08, 0.16], delay = [0, 0.6], life = [0.35, 0.55] },
	] },
	"mist_parts": { title = "もやが晴れる", group = 4, layers = [
		{ shape = S.PUFF, tones = [Color("e2bfb8"), Color("ab8a9c"), Color("7c6480")], n = 9, arc = [-100, 100], r = [0.5, 1.3], y = [0.2, 0.9], out = [0.5, 1.1], up = [0.05, 0.3], drag = 0.8, size = [0.28, 0.5], swell = Vector3(0.7, 0.12, 0.9), delay = [0, 0.4], life = [1.2, 1.7], near = 0.0 },
	] },
	"area_open": { title = "次のエリアが開く", group = 4, layers = [
		{ shape = S.SLIP, facing = F.TUMBLE, varied = true, tones = FEAST, energy = 0.9, n = 40, even = false, r = [0.2, 1.3], y = [0.1, 0.4], out = [0.2, 0.8], up = [4.0, 6.0], pull = Vector3(0, -2.6, 0), drag = 1.7, wobble = Vector2(0.18, 0.7), lands = true, size = [0.08, 0.13], spin = [-420, 420], delay = [0, 0.4], life = [2.0, 2.7], swell = Vector3(0.6, 0.05, 0.9) },
		{ shape = S.SLIP, facing = F.TUMBLE, varied = true, tones = FEAST_PALE, energy = 0.9, n = 30, even = false, r = [0.2, 1.3], y = [0.1, 0.4], out = [0.2, 0.8], up = [3.6, 5.6], pull = Vector3(0, -2.4, 0), drag = 1.7, wobble = Vector2(0.18, 0.7), lands = true, size = [0.08, 0.13], spin = [-420, 420], delay = [0, 0.4], life = [2.0, 2.7], swell = Vector3(0.6, 0.05, 0.9) },
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = GOLD, energy = 1.1, y = 0.04, n = 3, step = 0.2, size = [1.4, 2.4], swell = Vector3(0.05, 0.9, 0.2), form = 0.08, life = 1.1 },
	] },
	"rope_holds": { title = "縄にはばまれる", group = 4, layers = [
		{ shape = S.RING, facing = F.UPRIGHT, ending = E.THIN, tones = PAPER, energy = 0.9, at = Vector3(0, 0.8, 0), n = 3, step = 0.1, size = [0.5, 0.95], swell = Vector3(0.1, 0.9, 0.2), form = 0.09, life = 0.6 },
		{ shape = S.SHIDE, tones = PAPER, energy = 0.95, at = Vector3(0, 0.8, 0), n = 4, arc = [45, 405], r = 0.0, out = [0.7, 0.9], up = [-0.5, 0.9], drag = 2.0, size = 0.15, turn = [-30, 30], swell = Vector3(0.2, 0.25, 0.65), life = 0.75 },
	] },
	"guide_trail": { title = "道しるべの光", group = 4, endless = true, layers = [
		{ shape = S.ORB, tones = [Color("fffbe6"), Color("ffdc8a90"), Color("ffb85040")], energy = 1.15, n = 10, r = 0.10, y = 0.9, ahead = [0.9, 1.1], wobble = Vector2(0.14, 0.5), size = [0.05, 0.10], form = 0.4, step = 0.18, life = 1.8 },
		{ shape = S.GLINT, tones = WHITE, energy = 1.3, n = 6, r = 0.15, y = [0.8, 1.0], ahead = [0.7, 1.0], wobble = Vector2(0.14, 0.5), size = [0.05, 0.09], step = 0.3, life = 1.8 },
	] },
	# ---- 遊び
	"tag_touch": { title = "おにごっこ：タッチ", group = 5, layers = [
		{ shape = S.STAR, tones = GOLD, energy = 1.1, at = Vector3(0, 0.8, 0), size = 0.55, turn = 12, swell = Vector3(0.1, 0.25, 0.45), pop = 0.3, life = 0.42 },
		{ shape = S.STROKE, facing = F.WAY, tones = WHITE, energy = 1.1, at = Vector3(0, 0.8, 0), n = 11, r = 0.2, out = [2.0, 3.2], up = [-2.2, 2.4], drag = 5.0, size = [0.18, 0.28], stretch = Vector2(0.13, 1), life = [0.26, 0.38] },
		{ shape = S.STAR, varied = true, tones = [Color("fff0b0"), Color("ffc94f"), Color("ff8f5c")], energy = 1.05, at = Vector3(0, 0.8, 0), n = 8, out = [1.4, 2.2], up = [0.8, 2.2], pull = Vector3(0, -6, 0), size = [0.07, 0.11], spin = [-360, 360], delay = 0.06, life = [0.5, 0.75] },
	] },
	"tag_flee": { title = "おにごっこ：にげる", group = 5, endless = true, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 10, arc = [150, 210], r = 0.15, y = [0.06, 0.2], ahead = [-2.2, -1.2], up = [0.2, 0.7], drag = 1.8, size = [0.13, 0.24], step = 0.06, life = 0.6 },
		{ shape = S.DROP, facing = F.WAY, tones = WATER, energy = 1.0, n = 5, arc = [90, 270], r = 0.2, y = 1.05, ahead = [-1.8, -1.2], up = [0.8, 1.3], pull = Vector3(0, -4, 0), size = [0.08, 0.12], step = 0.12, life = 0.6 },
	] },
	"hide_rustle": { title = "かくれんぼ：かくれている", group = 5, endless = true, layers = [
		{ shape = S.LEAF, facing = F.TUMBLE, varied = true, tones = LEAVES, energy = 0.8, n = 9, r = [0.25, 0.45], y = [0.6, 1.1], out = [0.2, 0.5], up = [0.5, 1.0], pull = Vector3(0, -2.4, 0), drag = 1.0, lands = true, wobble = Vector2(0.10, 0.8), size = [0.10, 0.15], spin = [-240, 240], delay = [0, 1.4], life = [1.2, 1.5], swell = Vector3(0.2, 0.1, 0.8) },
		{ shape = S.STROKE, tones = WHITE, energy = 0.95, n = 4, arc = [-90, 90], r = 0.55, y = [0.8, 1.1], size = 0.09, turn = [-50, 50], stretch = Vector2(0.25, 1), swell = Vector3(0.2, 0.2, 0.5), delay = [0, 0.1], life = 0.75 },
	] },
	"hide_found": { title = "かくれんぼ：みいつけた", group = 5, layers = [
		{ shape = S.FOCUS, ending = E.FADE, tones = WHITE, energy = 1.05, at = Vector3(0, 0.75, 0), size = 1.7, near = 1.6, form = 0.48, swell = Vector3(1.25, 0.25, 0.7), life = 0.7 },
		{ shape = S.BANG, tones = [Color("ffd23c"), Color("ffd23c"), Color("7a2a1c")], energy = 1.0, at = Vector3(0, 1.66, 0), size = 0.28, turn = 8, swell = Vector3(0.1, 0.16, 0.85), pop = 0.4, life = 1.0 },
		{ shape = S.LEAF, facing = F.TUMBLE, varied = true, tones = LEAVES, energy = 0.8, n = 14, r = 0.2, y = [0.3, 0.9], out = [0.9, 1.8], up = [1.4, 2.6], pull = Vector3(0, -4, 0), drag = 0.8, lands = true, size = [0.10, 0.16], spin = [-420, 420], life = [0.9, 1.3] },
	] },
	"kite_wind": { title = "たこあげ：風をつかむ", group = 5, endless = true, layers = [
		{ shape = S.GUST, facing = F.UPRIGHT, tones = SKY, energy = 1.0, n = 6, r = [0.3, 1.0], y = [0.5, 2.1], up = 0.25, size = [0.5, 0.85], swell = Vector3(1, 0.01, 1), step = 0.3, life = 1.7, near = 0.0 },
		{ shape = S.STROKE, facing = F.WAY, tones = SKY, energy = 0.95, n = 8, r = [0.3, 1.1], y = [0.0, 0.8], up = [2.0, 3.0], size = [0.25, 0.4], stretch = Vector2(0.05, 1), delay = [0, 0.8], life = [0.6, 0.8] },
	] },
	"kite_high": { title = "たこあげ：高くあがった", group = 5, layers = [
		{ shape = S.KITE, tones = [Color("fff6e4"), Color("e8492f"), Color("2f6f96")], energy = 0.9, at = Vector3(0, 0.7, 0), up = 1.7, drag = 0.9, wobble = Vector2(0.10, 0.6), size = 0.42, turn = [8, 9], swell = Vector3(0.3, 0.15, 0.88), pop = 0.2, life = 1.9 },
		{ shape = S.RING, ending = E.THIN, tones = SKY, energy = 1.0, at = Vector3(0, 1.75, 0), n = 2, step = 0.18, size = [0.6, 0.95], swell = Vector3(0.1, 0.9, 0.2), form = 0.10, delay = 0.7, life = 0.75 },
		{ shape = S.GLINT, tones = WHITE, energy = 1.3, n = 10, r = [0.3, 0.8], y = [1.3, 2.3], size = [0.07, 0.14], delay = [0.75, 1.3], life = [0.35, 0.5] },
	] },
	"daruma_turn": { title = "だるま：ふりむいた", group = 5, layers = [
		{ shape = S.FOCUS, ending = E.FADE, tones = [Color("ff6a4a"), Color("ff6a4a"), Color("ff6a4a")], energy = 1.0, at = Vector3(0, 0.8, 0), size = 1.8, near = 1.6, form = 0.42, swell = Vector3(1.3, 0.2, 0.75), life = 0.8 },
		{ shape = S.GLINT, tones = [Color("ffffff"), Color("ff6a4a"), Color("ff6a4a")], energy = 1.3, at = Vector3(0, 1.0, 0), n = 2, arc = [0, 360], r = 0.10, size = 0.20, near = 0.4, swell = Vector3(0.1, 0.25, 0.5), life = 0.6 },
	] },
	"daruma_still": { title = "だるま：ぴたっと止まる", group = 5, layers = [
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = SKY, energy = 1.0, y = 0.04, size = 0.6, swell = Vector3(1.9, 0.35, 0.45), form = 0.16, life = 0.7 },
		{ shape = S.STROKE, tones = SKY, energy = 1.0, n = 8, r = 0.52, y = [0.3, 1.2], size = 0.11, stretch = Vector2(0.22, 1), swell = Vector3(1.5, 0.2, 0.6), life = 0.65 },
	] },
	"daruma_caught": { title = "だるま：うごいた！", group = 5, layers = [
		{ shape = S.ANGER, tones = RED, energy = 1.05, at = Vector3(0.24, 1.38, 0), size = 0.21, swell = Vector3(0.2, 0.2, 0.8), pop = 0.4, life = 0.9 },
		{ shape = S.STROKE, facing = F.WAY, tones = [Color("ffd0b0"), Color("ff6a4a"), Color("ff6a4a")], energy = 1.05, at = Vector3(0, 0.75, 0), n = 12, r = 0.35, out = [1.2, 2.0], up = [-1.5, 1.7], drag = 5.0, size = [0.16, 0.24], stretch = Vector2(0.15, 1), life = [0.3, 0.42] },
		{ shape = S.DROP, facing = F.WAY, tones = WATER, energy = 1.0, n = 7, r = 0.2, y = 1.1, out = [0.8, 1.3], up = [1.2, 2.0], pull = Vector3(0, -6, 0), size = [0.08, 0.12], delay = 0.12, life = [0.5, 0.65] },
	] },
	"shadow_ring": { title = "かげふみ：ねらわれた影", group = 5, endless = true, layers = [
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = SHADE, energy = 0.9, y = 0.03, n = 3, size = 0.95, swell = Vector3(1.2, 1.0, 0.55), form = 0.14, step = 0.5, spin = 60, life = 1.5 },
		{ shape = S.FLAME, facing = F.UPRIGHT, tones = SHADE, energy = 0.9, n = 9, r = 0.75, y = 0.12, up = 0.12, size = [0.13, 0.20], step = 0.12, life = 1.0 },
	] },
	"shadow_step": { title = "かげふみ：ふんだ！", group = 5, layers = [
		{ shape = S.SPLASH, facing = F.GROUND, tones = SHADE, energy = 0.9, y = 0.03, size = 1.15, swell = Vector3(0.1, 0.2, 0.55), pop = 0.15, life = 0.95 },
		{ shape = S.DROP, facing = F.WAY, tones = SHADE, energy = 0.95, n = 16, stray = [-10, 10], r = 0.2, y = 0.06, out = [1.0, 2.0], up = [2.2, 3.8], pull = Vector3(0, -8, 0), size = [0.09, 0.16], life = [0.55, 0.85] },
		{ shape = S.STAR, tones = GOLD, energy = 1.1, n = 5, y = 0.3, out = [0.9, 1.4], up = [1.6, 2.4], pull = Vector3(0, -5, 0), size = [0.07, 0.10], spin = [-300, 300], delay = 0.06, life = [0.6, 0.8] },
	] },
	"kagome_ring": { title = "かごめ：輪がまわる", group = 5, endless = true, layers = [
		{ shape = S.LANTERN, facing = F.UPRIGHT, tones = [Color("fff0b8"), Color("ff9d42"), Color("8c2a20")], energy = 1.1, n = 8, r = 1.05, y = 0.75, orbit = 0.9, wobble = Vector2(0.02, 0.5), size = 0.15, swell = Vector3(0.1, 0.06, 0.95), life = 6.0, delay = 0.0 },
		{ shape = S.ORB, tones = [Color("fff6cf"), Color("ffc86090"), Color("ffa04040")], energy = 1.05, n = 26, r = 1.05, y = 0.05, orbit = 0.9, up = 0.18, size = [0.03, 0.06], form = 0.4, step = 0.09, life = 2.4 },
	] },
	"kagome_behind": { title = "かごめ：うしろの正面", group = 5, layers = [
		{ shape = S.MIST, facing = F.UPRIGHT, ending = E.THIN, tones = [Color("9184bf"), Color("6a5b9c"), Color("4b3d80")], energy = 0.8, n = 3, arc = [140, 220], r = [0.5, 0.8], y = [0.4, 1.4], size = [0.5, 0.75], stretch = Vector2(1.3, 0.6), swell = Vector3(0.3, 0.3, 0.55), delay = [0, 0.2], life = [1.3, 1.6], near = 0.0 },
		{ shape = S.QUESTION, tones = [Color("ffe9b0"), Color("ffe9b0"), Color("4b3d80")], energy = 1.0, n = 5, arc = [90, 270], r = 0.75, y = [1.0, 1.6], size = [0.12, 0.2], turn = [-20, 20], swell = Vector3(0.1, 0.2, 0.8), pop = 0.3, step = 0.13, delay = 0.2, life = 0.9 },
	] },
	"won": { title = "遊びに勝った", group = 5, layers = [
		{ shape = S.SLIP, facing = F.TUMBLE, varied = true, tones = FEAST, energy = 0.9, n = 60, even = false, r = [0.05, 0.3], y = 1.1, out = [0.8, 2.6], up = [2.6, 5.0], pull = Vector3(0, -3.0, 0), drag = 1.6, wobble = Vector2(0.16, 0.7), lands = true, size = [0.07, 0.12], spin = [-420, 420], delay = [0, 0.12], life = [1.9, 2.6], swell = Vector3(0.6, 0.05, 0.9) },
		{ shape = S.STAR, tones = GOLD, energy = 1.15, n = 10, y = 0.9, out = [1.6, 2.4], up = [1.4, 2.8], pull = Vector3(0, -5, 0), size = [0.10, 0.16], spin = [-260, 260], life = [0.8, 1.1] },
		{ shape = S.CLOTH, facing = F.TUMBLE, varied = true, tones = FEAST, energy = 0.9, n = 9, r = 0.1, y = 1.1, out = [0.8, 1.6], up = [3.0, 4.2], pull = Vector3(0, -2.8, 0), drag = 1.4, lands = true, size = [0.26, 0.38], stretch = Vector2(1, 0.5), spin = [-120, 120], life = [1.8, 2.3], swell = Vector3(0.3, 0.1, 0.9) },
	] },
	"lost": { title = "遊びに負けた", group = 5, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = [Color("d6cfe2"), Color("a9a0bf"), Color("776e94")], n = 6, at = Vector3(0, 0.15, 0), r = 0.15, out = [0.5, 0.8], up = 0.1, drag = 2.4, size = [0.14, 0.22], life = [0.7, 1.0] },
		{ shape = S.LEAF, facing = F.TUMBLE, tones = AUTUMN, energy = 0.8, at = Vector3(0, 1.9, 0), ahead = 0.15, up = -0.55, wobble = Vector2(0.30, 0.6), lands = true, size = 0.18, spin = 100, life = 2.6, swell = Vector3(0.3, 0.08, 0.92) },
		{ shape = S.GUST, facing = F.UPRIGHT, tones = [Color("cfc8e0"), Color("cfc8e0"), Color("cfc8e0")], energy = 0.85, n = 2, r = 0.3, y = [0.4, 1.1], size = [0.6, 0.8], swell = Vector3(1, 0.01, 1), step = 0.35, delay = 0.3, life = 1.5, near = 0.0 },
	] },
	# ---- 町の空気
	"steam": { title = "おやきの湯気", group = 6, endless = true, layers = [
		{ shape = S.PUFF, ending = E.HOLES, tones = STEAM, n = 9, r = [0, 0.10], y = 0.05, up = [0.35, 0.5], wobble = Vector2(0.05, 0.4), size = [0.09, 0.16], swell = Vector3(0.3, 0.6, 0.5), step = 0.2, life = 1.8, spin = [-30, 30] },
	] },
	"falling_leaves": { title = "舞い落ちる葉", group = 6, endless = true, layers = [
		{ shape = S.LEAF, facing = F.TUMBLE, varied = true, tones = AUTUMN, energy = 0.8, n = 18, even = false, r = [0.1, 1.3], y = [2.3, 2.8], up = [-0.75, -0.5], ahead = 0.1, wobble = Vector2(0.26, 0.4), lands = true, size = [0.11, 0.17], spin = [-130, 130], delay = [0, 4.5], life = [4.2, 4.8], swell = Vector3(0.2, 0.05, 0.94) },
	] },
	"lamp_motes": { title = "灯りにただよう光", group = 6, endless = true, layers = [
		{ shape = S.ORB, tones = [Color("fff6cf"), Color("ffcf7a90"), Color("ffa85040")], energy = 1.1, n = 16, even = false, r = [0.1, 1.0], y = [0.2, 1.6], up = [0.08, 0.2], wobble = Vector2(0.18, 0.25), size = [0.03, 0.07], form = 0.4, swell = Vector3(0.0, 0.3, 0.6), delay = [0, 3.0], life = [2.6, 3.4] },
	] },
	"doves": { title = "はとが飛び立つ", group = 6, layers = [
		{ shape = S.FEATHER, facing = F.TUMBLE, tones = STEAM, energy = 0.85, n = 14, even = false, r = [0.1, 0.5], y = [0.2, 0.8], out = [0.4, 1.1], up = [1.0, 2.2], pull = Vector3(0, -1.6, 0), drag = 1.4, wobble = Vector2(0.20, 0.5), lands = true, size = [0.12, 0.19], spin = [-150, 150], delay = [0, 0.2], life = [1.8, 2.4], swell = Vector3(0.4, 0.05, 0.9) },
		{ shape = S.PUFF, ending = E.HOLES, tones = DUST, n = 6, r = 0.2, y = 0.06, out = [0.7, 1.1], up = 0.2, drag = 3.0, size = [0.10, 0.16], life = [0.4, 0.6] },
	] },
	"foxfire": { title = "きつね火", group = 6, endless = true, layers = [
		{ shape = S.FLAME, facing = F.UPRIGHT, tones = FOXFIRE, energy = 1.1, n = 5, r = [0.5, 1.0], y = [0.6, 1.3], up = 0.05, wobble = Vector2(0.10, 0.3), size = [0.15, 0.24], swell = Vector3(0.0, 0.15, 0.8), step = 0.5, life = 3.0 },
	] },
	"rain": { title = "天気雨", group = 6, endless = true, layers = [
		{ shape = S.STROKE, facing = F.WAY, tones = SKY, energy = 0.95, n = 40, even = false, r = [0.1, 1.7], y = 3.0, up = -7.0, size = [0.13, 0.20], stretch = Vector2(0.05, 1), swell = Vector3(1, 0.01, 1), delay = [0, 0.42], life = 0.42 },
		{ shape = S.RING, facing = F.GROUND, ending = E.THIN, tones = SKY, energy = 0.9, n = 16, even = false, r = [0.1, 1.7], y = 0.03, size = [0.10, 0.17], swell = Vector3(0.1, 0.9, 0.2), form = 0.2, delay = [0, 0.6], life = [0.45, 0.6] },
	] },
}


## The smoke that hides a change into a form.
static func change_into(form: String) -> String:
	return "change_" + form if ALL.has("change_" + form) else "change"


## Ids in the order they are shown, all or those of one group.
static func names(group := -1) -> Array[String]:
	var out: Array[String] = []
	for id: String in ALL:
		if group < 0 or ALL[id].group == group:
			out.append(id)
	return out
