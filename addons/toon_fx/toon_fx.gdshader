shader_type spatial;
render_mode unshaded, blend_mix, depth_draw_never, cull_disabled, shadows_disabled, fog_disabled;
// Every toon effect of ToonFxPack: flat tones with a hard edge, drawn by formula, without any picture.
// One particle is one square. Its matrix does not hold a pose but: X the speed it starts with, Y its pull (m/s2), origin where
// it starts. INSTANCE_CUSTOM is (size, delay, life, seed), COLOR is (angle, spin, pick of colour, free).

uniform int shape = 0;                       // see ToonFxPack.Shape
uniform int facing = 0;                      // see ToonFxPack.Facing
uniform int ending = 0;                      // see ToonFxPack.Ending
uniform vec4 light_tone : source_color = vec4(1.0);
uniform vec4 mid_tone : source_color = vec4(0.8);
uniform vec4 dark_tone : source_color = vec4(0.6);
uniform bool varied = false;                 // every particle takes one of the three tones instead of being shaded with them
uniform float energy = 0.0;                  // 0 is lit by the light of the place, above it shines by itself
uniform vec3 place_light = vec3(0.95);       // the light of the place; ToonFxPack.place_light sets it for all
uniform float drag = 0.0;
uniform float orbit = 0.0;                   // radians a second round the middle
uniform vec2 wobble = vec2(0.0);             // metres, times a second
uniform vec2 stretch = vec2(1.0);
uniform vec3 swell = vec3(0.4, 0.3, 0.6);    // size at first, share of life until full, share after which it ends
uniform float pop = 0.0;                     // swells beyond full size on the way
uniform float form = 0.5;                    // what it means depends on the shape
uniform float pull = 0.12;                   // metres towards the camera, so that the ground does not cut it
uniform bool endless = false;
uniform bool lands = false;                  // stays on the ground instead of falling through

instance uniform float age = 0.0;
instance uniform float until = 1e6;          // an endless one bears no more after this
instance uniform vec4 home = vec4(0.0, 0.0, 0.0, 1.0);     // middle, scale
instance uniform vec4 tint = vec4(1.0, 1.0, 1.0, 0.0);     // colour, how much of it

varying flat float k;
varying flat float gone;
varying flat float seed;
varying flat float pick;
varying flat vec2 above;                     // which way is up, seen from the square
varying vec2 p;
varying vec3 at;

float Hash1(float x) { return fract(sin(x * 127.1 + 3.7) * 43758.5453); }

void vertex()
{
    float size = INSTANCE_CUSTOM.x * home.w, life = INSTANCE_CUSTOM.z, t = age - INSTANCE_CUSTOM.y;
    seed = INSTANCE_CUSTOM.w; pick = COLOR.b; p = VERTEX.xy; above = vec2(0.0, 1.0);
    bool there = t >= 0.0;
    if (endless) { float round_ = floor(t / life); there = there && INSTANCE_CUSTOM.y + round_ * life < until; t -= round_ * life; seed = fract(seed + max(round_, 0.0) * 0.618); }
    else there = there && t < life;
    k = clamp(t / life, 0.0, 1.0); gone = clamp((k - swell.z) / max(1.0 - swell.z, 1e-3), 0.0, 1.0);
    if (!there) { POSITION = vec4(2.0, 2.0, 2.0, 1.0); }
    else {
        vec3 v = MODEL_MATRIX[0].xyz, a = MODEL_MATRIX[1].xyz;
        at = MODEL_MATRIX[3].xyz + v * (drag > 0.01 ? (1.0 - exp(-drag * t)) / drag : t) + a * (0.5 * t * t);
        vec3 way = v * exp(-drag * t) + a * t;
        float w = t * wobble.y * 6.283 + seed * 6.283, soft = min(t * 2.0, 1.0) * wobble.x * home.w;
        bool down = lands && at.y < home.y + 0.03;
        at += vec3(sin(w), 0.0, cos(w * 0.8)) * soft * (down ? 0.0 : 1.0);
        if (orbit != 0.0) { vec2 q = at.xz - home.xz; float o = orbit * t; q = vec2(q.x * cos(o) - q.y * sin(o), q.x * sin(o) + q.y * cos(o)); at.xz = home.xz + q; way = vec3(-q.y, way.y / max(abs(orbit), 0.01), q.x) * sign(orbit); }
        if (lands) at.y = max(at.y, home.y + 0.03);
        float open = clamp(k / max(swell.y, 1e-3), 0.0, 1.0), full = 1.0 - pow(1.0 - open, 3.0);
        size *= mix(swell.x, 1.0, full) * (1.0 + pop * sin(open * 3.1416));
        if (ending == 0) size *= 1.0 - gone * gone;
        float angle = COLOR.r + COLOR.g * (down ? 0.0 : t);
        vec2 q = VERTEX.xy * stretch;
        vec2 r = vec2(q.x * cos(angle) - q.y * sin(angle), q.x * sin(angle) + q.y * cos(angle)) * size;
        vec3 right = INV_VIEW_MATRIX[0].xyz, up = INV_VIEW_MATRIX[1].xyz;
        if (facing == 1) {                  // along its way
            up = normalize(way + 1e-5); right = normalize(cross(up, CAMERA_POSITION_WORLD - at) + 1e-6); r = q * size;
        } else if (facing == 2 || (facing == 3 && down)) {
            right = vec3(1.0, 0.0, 0.0); up = vec3(0.0, 0.0, -1.0);
        } else if (facing == 3) {           // tumbles through the air
            vec3 x = normalize(vec3(Hash1(seed), Hash1(seed + 1.3), Hash1(seed + 2.1)) * 2.0 - 1.0);
            float c = cos(angle * 1.7 + seed * 9.0), s = sin(angle * 1.7 + seed * 9.0);
            mat3 m = mat3(vec3(c + x.x * x.x * (1.0 - c), x.y * x.x * (1.0 - c) + x.z * s, x.z * x.x * (1.0 - c) - x.y * s), vec3(x.x * x.y * (1.0 - c) - x.z * s, c + x.y * x.y * (1.0 - c), x.z * x.y * (1.0 - c) + x.x * s), vec3(0.0));
            right = m[0]; up = m[1]; r = q * size;
        } else if (facing == 4) {           // stands upright
            right = normalize(vec3(right.x, 0.0, right.z)); up = vec3(0.0, 1.0, 0.0);
        }
        if (facing == 0 || facing == 4) above = vec2(sin(angle), cos(angle));
        at += right * r.x + up * r.y;
        vec4 seen = VIEW_MATRIX * vec4(at, 1.0);
        seen.xyz *= 1.0 - min(pull / max(-seen.z, 0.3), 0.5);      // nearer, and yet as large and where it was
        POSITION = PROJECTION_MATRIX * seen;
    }
}

float Edge(float d) { return clamp(d / max(fwidth(d), 1e-4) + 0.5, 0.0, 1.0); }
float Seg(vec2 q, vec2 a, vec2 b) { vec2 e = b - a, w = q - a; return length(w - e * clamp(dot(w, e) / dot(e, e), 0.0, 1.0)); }
float Box(vec2 q, vec2 b) { vec2 e = abs(q) - b; return -(length(max(e, 0.0)) + min(max(e.x, e.y), 0.0)); }
vec2 Turn(vec2 q, float a) { return vec2(q.x * cos(a) - q.y * sin(a), q.x * sin(a) + q.y * cos(a)); }
float Oval(vec2 q, vec2 r) { return (1.0 - length(q / r)) * min(r.x, r.y); }

float Star5(vec2 q, float r, float rf)
{
    const vec2 k1 = vec2(0.809016994375, -0.587785252292), k2 = vec2(-0.809016994375, -0.587785252292);
    q.x = abs(q.x); q -= 2.0 * max(dot(k1, q), 0.0) * k1; q -= 2.0 * max(dot(k2, q), 0.0) * k2; q.x = abs(q.x); q.y -= r;
    vec2 ba = rf * vec2(-k1.y, k1.x) - vec2(0.0, 1.0); float h = clamp(dot(q, ba) / dot(ba, ba), 0.0, r);
    return -length(q - ba * h) * sign(q.y * ba.x - q.x * ba.y);
}

float Heart(vec2 q)
{
    q = q * 0.62 + vec2(0.0, 0.56); q.x = abs(q.x);
    if (q.y + q.x > 1.0) return -(length(q - vec2(0.25, 0.75)) - 0.35355) / 0.62;
    vec2 a = q - vec2(0.0, 1.0), b = q - 0.5 * max(q.x + q.y, 0.0);
    return -sqrt(min(dot(a, a), dot(b, b))) * sign(q.x - q.y) / 0.62;
}

// How far inside the shape a point is. Tone: 0 light, 1 middle, 2 dark.
float Shape(vec2 q, out float tone)
{
    float r = length(q), a = atan(q.x, q.y), d = -1.0, up = dot(q, above);
    tone = 1.0;
    if (shape == 0) {            // a puff of smoke, eaten away by growing holes at its end
        float lobes = 4.0;
        for (int i = 0; i < 6; i++) { float n = float(i), u = n * 1.047 + seed * 6.28; lobes = min(lobes, length(q - vec2(cos(u), sin(u)) * (0.44 + 0.10 * sin(n * 2.4 + seed * 40.0))) / (0.37 + 0.09 * sin(n * 3.7 + seed * 23.0))); }
        d = (1.0 - min(lobes, r / 0.55)) * 0.45;
        float lit = up + dot(q, vec2(above.y, -above.x)) * -0.35 + 0.12 * sin(q.x * 7.0 + seed * 30.0) * sin(q.y * 6.0 + seed * 11.0);
        tone = lit > 0.22 ? 0.0 : lit > -0.34 ? 1.0 : 2.0;
        if (ending == 1) {
            vec2 e = Turn(vec2(0.0, 1.0), seed * 6.28);
            d = min(d, length(q - e * mix(0.75, 0.25, gone)) - 1.75 * gone);
            d = min(d, length(q + Turn(e, 1.1) * 0.5) - 0.9 * gone);
        }
    } else if (shape == 1) {     // a ring drawn with a brush; form is its width, it thins out at the end
        float w = form * (1.0 - gone) * (0.75 + 0.35 * sin(a * 2.0 + seed * 6.28) + 0.18 * sin(a * 5.0 + seed * 20.0));
        d = w * 0.5 - abs(r - 0.96 + form * 0.6); tone = r > 0.96 - form * 0.6 ? 0.0 : 1.0;
    } else if (shape == 2) {     // a glint with four points
        d = (0.96 - sqrt(abs(q.x)) - sqrt(abs(q.y))) * 0.5; d = max(d, 0.13 - r); tone = d > 0.09 ? 0.0 : 1.0;
    } else if (shape == 3) {     // a star
        d = Star5(q, 0.92, 0.48); tone = d > 0.14 ? 0.0 : 1.0;
    } else if (shape == 4) {     // a ball of light: bright middle, flat halo; form is the size of the middle
        d = 0.94 - r; tone = r < form ? 0.0 : r < form + (1.0 - form) * 0.45 ? 1.0 : 2.0;
    } else if (shape == 5) {     // a stroke that tapers to both ends
        d = (1.0 - q.y * q.y) * 0.9 - abs(q.x); d *= 0.5; tone = abs(q.x) < 0.45 * (1.0 - q.y * q.y) ? 0.0 : 1.0;
    } else if (shape == 6) {     // a leaf with its rib
        float w = 0.46 * sin(clamp((q.y + 0.72) / 1.62, 0.0, 1.0) * 3.1416) * (1.0 - 0.25 * q.y);
        d = max(w - abs(q.x), 0.05 - Seg(q, vec2(0.0, -0.98), vec2(0.0, -0.6))); if (abs(q.y) > 0.98) d = -1.0;
        tone = abs(q.x) < 0.035 ? 2.0 : q.x > 0.0 ? 0.0 : 1.0; if (abs(fract(q.y * 3.0 - abs(q.x) * 2.0) - 0.5) < 0.06 && w > 0.1) tone = 2.0;
    } else if (shape == 7) {     // folded paper from a sacred rope
        d = max(max(Box(q - vec2(-0.22, 0.62), vec2(0.30, 0.32)), Box(q - vec2(0.08, 0.05), vec2(0.30, 0.32))), Box(q - vec2(0.36, -0.55), vec2(0.30, 0.38)));
        tone = q.y > 0.33 ? 0.0 : q.y > -0.20 ? 1.0 : 0.0; if (q.y < 0.33 && q.y > 0.25 || q.y < -0.20 && q.y > -0.28) tone = 2.0;
    } else if (shape == 8) {     // a note
        d = max(max(Oval(Turn(q - vec2(-0.30, -0.60), -0.35), vec2(0.36, 0.26)), 0.065 - Seg(q, vec2(0.0, -0.55), vec2(0.0, 0.78))), 0.13 - Seg(q, vec2(0.05, 0.72), vec2(0.48, 0.34))); tone = q.y > 0.1 ? 0.0 : 1.0;
    } else if (shape == 9) {     // a heart
        d = Heart(q); tone = length(q - vec2(-0.38, 0.34)) < 0.17 ? 0.0 : d > 0.10 ? 1.0 : 2.0;
    } else if (shape == 10) {    // !
        float w = mix(0.12, 0.27, clamp((q.y + 0.25) / 1.2, 0.0, 1.0)); d = max(min(w - abs(q.x), 0.62 - abs(q.y - 0.36)), 0.20 - length(q - vec2(0.0, -0.70))); tone = d > 0.07 ? 0.0 : 2.0;
    } else if (shape == 11) {    // ?
        vec2 c = q - vec2(0.0, 0.42); float bow = c.x < 0.0 && c.y < 0.0 ? min(length(c - vec2(-0.38, 0.0)), length(c - vec2(0.0, -0.38))) : abs(length(c) - 0.38);
        d = max(max(0.15 - bow, 0.15 - Seg(q, vec2(0.0, 0.04), vec2(0.0, -0.20))), 0.18 - length(q - vec2(0.0, -0.68))); tone = d > 0.06 ? 0.0 : 2.0;
    } else if (shape == 12) {    // a drop
        if (facing == 1) q.y = -q.y; float y = (q.y + 0.95) / 1.9; d = (0.98 * sqrt(max(y * (1.0 - y), 0.0)) * pow(max(1.0 - y, 0.0), 0.55) * 1.35 - abs(q.x)) * 0.7; if (y < 0.0 || y > 1.0) d = -1.0; tone = length((q - vec2(-0.18, -0.35)) / vec2(0.12, 0.22)) < 1.0 ? 0.0 : q.x > 0.24 - 0.2 * q.y - 0.12 ? 2.0 : 1.0;
    } else if (shape == 13) {    // a spiral; form is its number of turns
        float arm = fract(r * form * 2.0 - a / 6.2832 + 0.5) - 0.5; d = min(0.24 * (1.0 - gone) * (1.2 - r * 0.5) - abs(arm), (0.95 - r)) * 0.4 / max(form, 0.5); tone = r < 0.5 ? 0.0 : 1.0;
    } else if (shape == 14) {    // a flame that licks upwards
        float y = (q.y + 1.0) * 0.5, sway = sin(y * 5.0 - k * 22.0 + seed * 6.28) * 0.20 * y; float x = q.x - sway;
        float w = 0.80 * sqrt(max(y, 0.0) * 1.9) * pow(max(1.0 - y, 0.0), 0.75) * 1.25; d = (w - abs(x)) * 0.6; if (y < 0.0 || y > 1.0) d = -1.0;
        float y1 = (y - 0.035) * 1.28, y2 = (y - 0.07) * 1.75, w1 = 0.62 * sqrt(max(y1, 0.0) * 1.9) * pow(max(1.0 - y1, 0.0), 0.75) * 1.25, w2 = 0.38 * sqrt(max(y2, 0.0) * 1.9) * pow(max(1.0 - y2, 0.0), 0.75) * 1.25;
        tone = w2 > abs(x) ? 0.0 : w1 > abs(x) ? 1.0 : 2.0;
    } else if (shape == 15) {    // the print of a paw
        d = max(Oval(q - vec2(0.0, -0.32), vec2(0.50, 0.42)), max(max(Oval(Turn(q - vec2(-0.66, 0.16), -0.4), vec2(0.19, 0.27)), Oval(Turn(q - vec2(0.66, 0.16), 0.4), vec2(0.19, 0.27))), max(Oval(q - vec2(-0.25, 0.56), vec2(0.20, 0.29)), Oval(q - vec2(0.25, 0.56), vec2(0.20, 0.29))))); tone = up > 0.0 ? 0.0 : 1.0;
    } else if (shape == 16) {    // a straw sandal
        d = Oval(q, vec2(0.50, 0.94)); float v = min(Seg(q, vec2(0.0, 0.52), vec2(-0.36, -0.05)), Seg(q, vec2(0.0, 0.52), vec2(0.36, -0.05)));
        tone = v < 0.075 ? 2.0 : fract(q.y * 5.0 + abs(q.x) * 0.6) < 0.5 ? 0.0 : 1.0;
    } else if (shape == 17) {    // a paper lantern
        d = max(Oval(q, vec2(0.66, 0.80)), Box(q - vec2(0.0, 0.0), vec2(0.30, 0.90))); tone = abs(q.y) > 0.72 ? 2.0 : abs(fract(q.y * 4.0) - 0.5) > 0.44 ? 1.0 : r < 0.46 ? 0.0 : 1.0;
    } else if (shape == 18) {    // a waving length of cloth
        float f = q.x * 3.2 - k * 9.0 + seed * 6.28, c = sin(f) * 0.26 * (0.35 + 0.65 * abs(q.x)); float w = 0.30 * (1.0 - smoothstep(0.6, 1.0, abs(q.x)) * 0.8);
        d = min(w - abs(q.y - c), 0.98 - abs(q.x)) * 0.8; tone = cos(f) > 0.25 ? 0.0 : cos(f) > -0.45 ? 1.0 : 2.0;
    } else if (shape == 19) {    // a bank of mist as on painted screens: rounded bars that slide apart
        float s1 = seed * 2.0 - 1.0; d = -1.0;
        for (int i = 0; i < 4; i++) { float n = float(i), y = 0.60 - n * 0.40, shift = 0.32 * sin(n * 2.3 + seed * 12.0) + (mod(n, 2.0) * 2.0 - 1.0) * gone * 0.5, wide = (0.42 + 0.22 * Hash1(seed + n)) * (1.0 - gone); d = max(d, (0.215 - Seg(q, vec2(shift - wide, y), vec2(shift + wide + 0.001, y))) - gone * 0.23); }
        tone = d < 0.045 ? 1.0 : up > -0.1 + 0.2 * s1 ? 0.0 : 1.0;
    } else if (shape == 20) {    // lines that point at the middle; form is how far they reach in. They stand still: nothing here may flicker
        float n = 34.0, c = floor(a / 6.2832 * n), f = fract(a / 6.2832 * n) - 0.5, h = Hash1(c + seed * 50.0), inner = form + 0.30 * h; d = min((r - inner) * 0.42 * (0.4 + 0.6 * h) - abs(f), (1.0 - r) * 3.0) * r * 0.18; tone = 0.0;
    } else if (shape == 21) {    // a splash of ink
        float edge = 0.56 + 0.13 * sin(a * 5.0 + seed * 30.0) + 0.12 * sin(a * 8.0 + seed * 17.0) + 0.09 * sin(a * 13.0 + seed * 50.0); d = (edge * (1.0 - gone) - r) * 0.7; tone = r < edge * 0.55 ? 2.0 : 1.0;
        if (r > edge * 0.82) tone = 0.0;
    } else if (shape == 22) {    // a slip of paper
        d = Box(q, vec2(0.40, 0.62)); tone = 0.0;
    } else if (shape == 23) {    // a line of wind that ends in a curl, drawn from its tail to its tip
        float along, off; vec2 c = vec2(0.52, 0.30);
        if (q.x < 0.52 && q.y < 0.02) { along = (q.x + 1.0) / 1.52 * 0.5; off = abs(q.y + 0.10 + 0.05 * sin(q.x * 4.0)); }
        else { vec2 e = q - c; float u = atan(e.x, -e.y); if (u < 0.0) u += 6.2832; float want = mix(0.40, 0.10, u / 6.2832); along = 0.5 + u / 6.2832 * 0.5; off = abs(length(e) - want); }
        float head = k * 2.0, tail = head - 0.95; d = 0.048 * smoothstep(max(tail, -0.02), max(tail, -0.02) + 0.45, along) * smoothstep(head, head - 0.10, along) - off; if (along < tail || along > head) d = -1.0; tone = 0.0;
    } else if (shape == 24) {    // the flower a teacher draws round good work, drawn as one watches
        float turn_ = a / 6.2832; if (turn_ < 0.0) turn_ += 1.0; float head = clamp(k / 0.45, 0.0, 1.0) * 3.0;
        float best = 1.0; for (int i = 0; i < 2; i++) { float along = turn_ + float(i); if (along < head) best = min(best, abs(r - (0.07 + along * 0.21))); }
        if (turn_ + 2.0 < head) best = min(best, abs(r - (0.66 + 0.20 * abs(sin(turn_ * 3.1416 * 7.0))))); d = 0.062 - best; tone = 1.0;
    } else if (shape == 25) {    // the mark of a vein that throbs: angry
        vec2 e = abs(q); d = min(0.13 - abs(length(e - vec2(0.95, 0.95)) - 0.70), 0.90 - max(e.x, e.y)); tone = 1.0;
    } else if (shape == 26) {    // Z
        d = 0.15 - min(min(Seg(q, vec2(-0.55, 0.62), vec2(0.55, 0.62)), Seg(q, vec2(0.55, 0.62), vec2(-0.55, -0.62))), Seg(q, vec2(-0.55, -0.62), vec2(0.55, -0.62))); tone = d > 0.05 ? 0.0 : 2.0;
    } else if (shape == 27) {    // a flower with five petals
        float w = 0.52 + 0.38 * pow(abs(cos(a * 2.5)), 0.7); d = (w - r) * 0.7; tone = r < 0.22 ? 2.0 : r < 0.50 ? 1.0 : 0.0;
    } else if (shape == 28) {    // a feather
        float w = 0.30 * sin(clamp((q.y + 0.6) / 1.55, 0.0, 1.0) * 3.1416); d = max(w - abs(q.x - 0.10 * q.y * q.y), 0.035 - Seg(q, vec2(0.04, -0.95), vec2(0.02, -0.5))); if (abs(q.y) > 0.97) d = -1.0; tone = abs(q.x - 0.10 * q.y * q.y) < 0.03 ? 2.0 : q.x > 0.0 ? 1.0 : 0.0;
    } else if (shape == 29) {    // a kite
        float tails = min(abs(q.x - 0.22 - 0.05 * sin(q.y * 14.0 + k * 40.0)), abs(q.x + 0.22 + 0.05 * sin(q.y * 14.0 + k * 40.0))); d = max(min(0.60 - abs(q.x), min(0.95 - q.y, q.y + 0.35)), min(0.045 - tails, min(-0.30 - q.y, q.y + 0.97)));
        tone = q.y < -0.35 ? 0.0 : abs(q.x) + abs(q.y - 0.30) * 0.92 < 0.42 ? 0.0 : q.x * (q.y - 0.30) > 0.0 ? 1.0 : 2.0;
    } else if (shape == 30) {    // a blob of jelly with a shine
        d = 0.94 - r; tone = length((q - vec2(-0.32, 0.38)) / vec2(0.24, 0.17)) < 1.0 ? 0.0 : length(q - vec2(-0.14, 0.16)) > 0.80 ? 2.0 : 1.0;
    } else if (shape == 31) {    // a light bulb
        d = max(0.56 - length(q - vec2(0.0, 0.34)), Box(q - vec2(0.0, -0.45), vec2(0.27, 0.42))); tone = q.y < -0.30 ? (abs(fract(q.y * 5.0) - 0.5) < 0.18 ? 1.0 : 2.0) : abs(length(q - vec2(0.0, 0.34)) - 0.22) < 0.05 && q.y < 0.40 || abs(q.x) < 0.03 && q.y < 0.14 ? 1.0 : 0.0;
    }
    return d;
}

float t_flap(float k_, float s) { return k_ * 34.0 + s * 6.28; }
float Line(float at_, float w) { return w - abs(at_); }
vec2 Round(vec2 q, float n) { float a = atan(q.x, q.y), s = 6.2832 / n; a = mod(a + s * 0.5, s) - s * 0.5; return vec2(sin(a), cos(a)) * length(q); }

// The shapes of the second book.
float More(vec2 q, out float tone)
{
    float r = length(q), a = atan(q.x, q.y), d = -1.0;
    tone = 1.0;
    if (shape == 32) {           // the path of a blade: a crescent that is drawn and runs out; form is its width, above 1 it goes all the way round
        bool round_ = form > 1.0; float span = round_ ? 0.99 : 0.70, w0 = round_ ? form - 1.0 : form, u = a / 3.1416;
        float head = mix(-span, span, 1.0 - pow(1.0 - clamp(k / 0.40, 0.0, 1.0), 2.0)), tail = mix(-span, span, clamp((k - 0.22) / 0.78, 0.0, 1.0));
        float along = clamp((u - tail) / max(head - tail, 0.01), 0.0, 1.0); float w = w0 * pow(along, 0.8) * smoothstep(1.0, 0.86, along);
        d = min(0.96 - r, r - (0.96 - w)) * 0.8; d = min(d, min(u - tail, head - u) * 2.5); tone = r > 0.96 - w * 0.42 ? 0.0 : r > 0.96 - w * 0.78 ? 1.0 : 2.0;
    } else if (shape == 33) {    // a bolt of lightning, with one branch
        float y = (1.0 - q.y) * 3.0, n = floor(y), f = fract(y);
        float x0 = (Hash1(n + floor(seed * 90.0)) - 0.5) * 0.62, x1 = (Hash1(n + 1.0 + floor(seed * 90.0)) - 0.5) * 0.62; if (n < 0.5) x0 *= 0.4;
        float w = mix(0.17, 0.07, (1.0 - q.y) * 0.5) * (1.0 - gone); d = (w - abs(q.x - mix(x0, x1, f))) * 0.7;
        vec2 b0 = vec2(mix(x0, x1, 0.0), 0.0); float side_ = seed > 0.5 ? 1.0 : -1.0; vec2 s0 = vec2((Hash1(3.0 + floor(seed * 90.0)) - 0.5) * 0.62, 0.0);
        d = max(d, max(0.05 * (1.0 - gone) - Seg(q, s0, vec2(side_ * 0.45, -0.24)), 0.035 * (1.0 - gone) - Seg(q, vec2(side_ * 0.45, -0.24), vec2(side_ * 0.40, -0.55))));
        d = min(d, 0.99 - abs(q.y)); tone = d > w * 0.32 ? 0.0 : 1.0;
    } else if (shape == 34) {    // a crystal
        float w = 0.40 * min(min((q.y + 1.0) / 0.35, (1.0 - q.y) / 0.80), 1.0); d = (w - abs(q.x)) * 0.8;
        float ridge = -0.10 + 0.22 * (seed - 0.5); tone = q.x < ridge * w * 2.5 - 0.02 && q.x > -w * 0.75 ? 0.0 : q.x > w * 0.45 ? 2.0 : 1.0;
    } else if (shape == 35) {    // a broken stone
        d = 1.0; float best = -1.0, pick_ = 0.0;
        for (int i = 0; i < 7; i++) { float n = float(i), u = n * 0.8976 + Hash1(seed * 7.0 + n) * 0.5, c = dot(q, vec2(sin(u), cos(u))) - 0.62 - 0.26 * Hash1(seed + n * 3.0); d = min(d, -c); if (c > best) { best = c; pick_ = u; } }
        vec2 l = q - 0.18 * above + vec2(0.10, 0.0); float lit = dot(q, above) * 0.9 - q.x * 0.45; tone = lit > 0.20 + 0.15 * sin(seed * 40.0) ? 0.0 : lit > -0.35 ? 1.0 : 2.0;
    } else if (shape == 36) {    // a magic circle; it is drawn at first and thins out at the end
        float w = 0.026 * (1.0 - gone), turn_ = fract(a / 6.2832 + 1.0); d = max(Line(r - 0.95, w), Line(r - 0.76, w * 0.8)); d = max(d, Line(r - 0.30, w));
        vec2 t3 = Round(q, 3.0), u3 = Round(-q, 3.0); d = max(d, max(Line(t3.y - 0.38, w * 0.8), Line(u3.y - 0.38, w * 0.8)) - max(0.0, r - 0.76) * 9.0);
        vec2 t12 = Round(q, 12.0); float c = floor(turn_ * 12.0 + 0.5); d = max(d, min(max(Line(t12.x, 0.018 + 0.030 * Hash1(c)), Line(t12.y - 0.855, 0.014)), Line(t12.y - 0.855, 0.055)) * step(0.001, 1.0 - gone));
        vec2 t6 = Round(Turn(q, 0.5236), 6.0); d = max(d, 0.055 * (1.0 - gone) - length(t6 - vec2(0.0, 0.53)));
        if (turn_ > clamp(k / max(swell.y, 1e-3), 0.0, 1.0) * 1.001 && !endless) d = -1.0; tone = r > 0.70 ? 0.0 : 1.0;
    } else if (shape == 37) {    // a shell of six-sided cells
        float zoom = 1.0 + 0.35 * r * r; vec2 h = q * zoom * 3.4, s = vec2(1.7320508, 1.0), g0 = mod(h, s) - s * 0.5, g1 = mod(h - s * 0.5, s) - s * 0.5, g = dot(g0, g0) < dot(g1, g1) ? g0 : g1, id_ = h - g; g = abs(g);
        float edge = 0.5 - max(g.y, dot(g, vec2(0.8660254, 0.5))); d = 0.96 - r; float shine = sin(id_.x * 0.9 + id_.y * 1.3 - k * 6.2832 * (endless ? 1.0 : 2.0));
        tone = r > 0.90 || edge < 0.045 ? 0.0 : shine > 0.62 ? 1.0 : 2.0; if (gone > 0.0 && Hash1(id_.x * 3.0 + id_.y * 7.0) < gone * 1.05) d = -1.0;
    } else if (shape == 38) {    // a coin that turns
        float c = cos(k * 17.0 + seed * 6.28), w = max(abs(c), 0.10); vec2 e = vec2(q.x / w, q.y); float re = length(e); d = (0.92 - re) * w; tone = re > 0.70 ? 1.0 : 0.0;
        if (max(abs(e.x), abs(e.y)) < 0.24) tone = 2.0; if (w < 0.16) tone = 2.0;
    } else if (shape == 39) {    // a cut stone
        vec2 e = vec2(abs(q.x), q.y); d = min(min(0.62 - q.y, 0.94 - e.x), min((1.24 - e.x * 0.75 - q.y) * 0.8, (q.y * 0.62 + 0.62 - e.x * 0.66) * 0.8));
        tone = q.y > 0.22 ? (e.x < 0.34 ? 0.0 : q.x < 0.0 ? 1.0 : 2.0) : e.x < 0.42 * (q.y + 0.98) / 1.2 ? (q.x < 0.0 ? 0.0 : 1.0) : q.x < 0.0 ? 1.0 : 2.0;
    } else if (shape == 40) {    // a skull, rather round and friendly
        d = max(Oval(q - vec2(0.0, 0.18), vec2(0.78, 0.70)), Box(q - vec2(0.0, -0.52), vec2(0.36, 0.26)) + 0.06); tone = q.x < 0.36 ? 0.0 : 1.0;
        vec2 e = vec2(abs(q.x), q.y); if (length((e - vec2(0.33, 0.06)) / vec2(0.21, 0.24)) < 1.0 || abs(q.x) < 0.07 - (q.y + 0.18) * -0.35 && q.y < -0.16 && q.y > -0.32 || q.y < -0.50 && abs(fract(q.x * 4.2 + 0.5) - 0.5) < 0.11) tone = 2.0;
    } else if (shape == 41) {    // a cog
        vec2 t = Round(q, 8.0); d = max(0.68 - r, min(0.95 - t.y, 0.17 - (t.y - 0.8) * 0.25 - abs(t.x))); d = min(d, r - 0.26); tone = r < 0.44 ? 2.0 : q.y - q.x * 0.5 > 0.0 ? 0.0 : 1.0;
    } else if (shape == 42) {    // sights
        vec2 t = Round(q, 4.0); float w = 0.05 * (1.0 - gone); d = min(Line(r - 0.70, w), abs(t.x) - 0.14); d = max(d, min(Line(t.x, w), 0.17 - abs(t.y - 0.78))); d = max(d, 0.07 * (1.0 - gone) - r); tone = r < 0.2 ? 1.0 : 0.0;
    } else if (shape == 43) {    // a butterfly that beats its wings
        float flap = 0.28 + 0.72 * abs(cos(t_flap(k, seed))); vec2 e = vec2(abs(q.x) / flap, q.y); float wings = max(Oval(Turn(e - vec2(0.50, 0.34), 0.6), vec2(0.36, 0.52)), Oval(Turn(e - vec2(0.40, -0.40), -0.7), vec2(0.28, 0.40)));
        d = max(wings * flap, 0.07 - Seg(q, vec2(0.0, -0.45), vec2(0.0, 0.40))); tone = abs(q.x) < 0.07 && abs(q.y) < 0.46 ? 2.0 : wings < 0.085 ? 1.0 : length(e - vec2(0.52, 0.42)) < 0.13 ? 1.0 : 0.0;
    } else if (shape == 44) {    // a snowflake
        vec2 t = Round(q, 6.0); t.x = abs(t.x); d = min(Line(t.x, 0.065), 0.95 - t.y); d = max(d, 0.055 - min(Seg(t, vec2(0.0, 0.52), vec2(0.24, 0.76)), Seg(t, vec2(0.0, 0.28), vec2(0.16, 0.44)))); tone = r > 0.45 ? 0.0 : 1.0;
    } else if (shape == 45) {    // the jagged star behind a blow in a comic
        float n = 11.0, u = fract(a / 6.2832 * n + seed) - 0.5, c = floor(a / 6.2832 * n + seed); c = mod(c + n, n);
        float tip = 0.74 + 0.25 * Hash1(c + floor(seed * 50.0)), edge = mix(tip, 0.44, pow(abs(u) * 2.0, 0.8)); float hole = gone * 1.05; d = min(edge - r, r - hole * edge) * 0.6; tone = r < edge * mix(0.56, 1.0, gone) ? 0.0 : r < edge * 0.80 ? 1.0 : 2.0;
    } else if (shape == 46) {    // cracks that run out over the ground
        float n = 7.0, best = -1.0; for (int i = 0; i < 7; i++) { float m = float(i), u = m * 0.8976 + Hash1(m + seed * 9.0) * 0.6, far = 0.62 + 0.36 * Hash1(m * 2.0 + seed); vec2 dir = vec2(sin(u), cos(u)), nor = vec2(dir.y, -dir.x); float y = dot(q, dir), x = dot(q, nor); float bend = 0.07 * (abs(fract(y * 3.2 + m * 0.37) - 0.5) * 4.0 - 1.0) * smoothstep(0.0, 0.2, y);
            float grown = far * clamp(k / max(swell.y, 1e-3), 0.0, 1.0); if (y > -0.02 && y < grown) best = max(best, 0.085 * (1.0 - y / max(grown, 0.01)) * (1.0 - gone) - abs(x - bend)); }
        d = best; tone = d > 0.022 ? 2.0 : 1.0;
    } else if (shape == 47) {    // a soap bubble
        d = 0.94 - r; bool shine = abs(length(q) - 0.66) < 0.07 && a < -0.35 && a > -1.25 || length(q - vec2(0.42, -0.46)) < 0.09; tone = shine ? 0.0 : r > 0.82 ? 1.0 : 2.0; if (gone > 0.0) d = min(d, r - gone * 1.0);
    } else if (shape == 48) {    // a plus
        d = max(Box(q, vec2(0.27, 0.86)), Box(q, vec2(0.86, 0.27))); tone = d > 0.09 ? 0.0 : 1.0;
    } else if (shape == 49) {    // an arrowhead that points up
        float y = q.y - 0.30 + abs(q.x) * 0.80; d = min(0.26 - abs(y), 0.86 - abs(q.x)) * 0.75; tone = y > 0.0 ? 0.0 : 1.0;
    } else if (shape == 50) {    // half a rainbow in three bands; form is where the bands begin
        float w = (0.97 - form) / 3.0, u = (a / 1.5708 + 1.0) * 0.5, head = clamp(k / max(swell.y, 1e-3), 0.0, 1.0), tail = gone; d = min(min(0.97 - r, r - form), (q.y + 0.02) * 2.0); d = min(d, min(head - u, u - tail) * 2.5); tone = floor((0.97 - r) / w);
    } else if (shape == 51) {    // a key
        d = min(0.34 - length(q - vec2(0.0, 0.56)), length(q - vec2(0.0, 0.58)) - 0.14); d = max(d, Box(q - vec2(0.0, -0.32), vec2(0.095, 0.60))); d = max(d, max(Box(q - vec2(0.21, -0.78), vec2(0.17, 0.09)), Box(q - vec2(0.17, -0.50), vec2(0.13, 0.08)))); tone = q.x < 0.02 ? 0.0 : 1.0;
    } else if (shape == 52) {    // a square
        d = Box(q, vec2(0.80)); tone = d > 0.16 ? 1.0 : 0.0;
    } else if (shape == 53) {    // the funnel of a whirlwind
        float y = (q.y + 1.0) * 0.5, sway = 0.10 * sin(y * 5.0 - k * 6.2832) * (1.0 - y * 0.4), w = 0.10 + 0.74 * pow(y, 1.35) * (1.0 - gone); float x = (q.x - sway) / w; float bow = sqrt(max(1.0 - x * x, 0.0));
        float bands = fract(y * 5.0 + bow * 0.24 + x * 0.16 - k * 3.0 + seed); float hem = min(y * 2.0 - bow * -0.05, (1.0 - y) * 2.0 + bow * 0.10 - 0.10); d = min((1.0 - abs(x)) * w, hem); d = min(d, (0.40 - abs(bands - 0.5)) * 0.28); tone = x < -0.25 ? 0.0 : x < 0.45 ? 1.0 : 2.0;
    } else if (shape == 54) {    // a clock
        d = 0.94 - r; vec2 t = Round(q, 12.0); float go = -k * form; vec2 h1 = vec2(sin(go * 6.2832), cos(go * 6.2832)), h2 = vec2(sin(go * 0.5236 + 1.0), cos(go * 0.5236 + 1.0));
        tone = r > 0.80 ? 1.0 : 0.0; if (0.035 - Seg(t, vec2(0.0, 0.62), vec2(0.0, 0.72)) > 0.0 || 0.045 - Seg(q, vec2(0.0), h1 * 0.60) > 0.0 || 0.06 - Seg(q, vec2(0.0), h2 * 0.38) > 0.0 || r < 0.09) tone = 2.0;
    } else if (shape == 55) {    // a crown
        float x = abs(q.x), top = max(0.62 - abs(q.x) * 1.9, 0.50 - abs(x - 0.80) * 2.6); d = min(min(max(top, -0.18) - q.y, q.y + 0.66), 0.86 - x - max(-q.y, 0.0) * 0.10) * 0.6; d = max(d, 0.11 - min(length(q - vec2(0.0, 0.70)), length(vec2(x, q.y) - vec2(0.80, 0.58))));
        tone = q.y < -0.36 ? 1.0 : 0.0; if (length((vec2(x, q.y) - vec2(0.42, -0.50)) / vec2(0.09)) < 1.0 || length(q - vec2(0.0, -0.14)) < 0.13) tone = 2.0;
    } else if (shape == 56) {    // a chest whose lid goes up; form is unused
        float open_ = clamp((k - 0.10) / 0.12, 0.0, 1.0) * 0.34; float box_ = Box(q - vec2(0.0, -0.45), vec2(0.80, 0.40)); vec2 l = q - vec2(0.0, 0.0 + open_); float lid = min(Oval(l - vec2(0.0, -0.04), vec2(0.84, 0.52)), l.y);
        d = max(box_, lid); if (open_ > 0.0 && abs(q.x) < 0.74 && q.y > -0.08 && q.y < open_ + 0.02) { d = max(d, 0.05); tone = 0.0; }
        else { bool band = abs(abs(q.x) - 0.52) < 0.08 || lid > 0.0 && lid < 0.07 || box_ > 0.0 && box_ < 0.07 || abs(q.x) < 0.12 && abs(q.y + 0.16) < 0.12; tone = band ? 1.0 : 2.0; }
    }
    return d;
}

void fragment()
{
    float tone, d = shape < 32 ? Shape(p, tone) : More(p, tone), cover = Edge(d);
    if (cover < 0.01) discard;
    if (varied) tone = floor(pick * 2.999);
    vec3 paint = tone < 0.5 ? light_tone.rgb : tone < 1.5 ? mid_tone.rgb : dark_tone.rgb;
    float clear = tone < 0.5 ? light_tone.a : tone < 1.5 ? mid_tone.a : dark_tone.a;
    paint = mix(paint, tint.rgb * (0.35 + 0.65 * dot(paint, vec3(0.33))), tint.a);
    if (facing == 3 && !FRONT_FACING) paint *= 0.72;
    float near = clamp((distance(CAMERA_POSITION_WORLD, at) - 0.4) * 1.2, 0.0, 1.0);
    ALBEDO = paint * (energy > 0.0 ? vec3(energy) : place_light);
    ALPHA = cover * clear * near * (ending == 3 ? 1.0 - gone : 1.0);
}
