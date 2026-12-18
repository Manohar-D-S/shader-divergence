out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime; // Time
uniform vec2 iResolution; // Resolution

// Domain warping function
vec2 warp(vec2 p) {
    float scale = 10.0 + sin(iTime * 0.5) * 2.0;
    float freq = 10.0 + cos(iTime * 0.3) * 2.0;
    float offset = sin(iTime * 0.7) * 0.5;
    p.x += sin(p.y * freq + iTime * 0.3) * scale + offset;
    p.y += cos(p.x * freq + iTime * 0.2) * scale + offset;
    return p;
}

// Perlin noise function
float perlin(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    vec2 u = f * f;
    vec2 v = 1.0 - u;
    vec2 w = v * v;
    vec2 x = u * v;
    vec2 y = u * w;
    vec2 z = v * w;

    vec2 hash = fract(sin(mod(vec2(dot(i, vec2(127.1, 311.7)), dot(i, vec2(269.5, 183.3))), 6.28318530718)) * 43758.5453);
    vec2 hash1 = hash;
    vec2 hash2 = hash + vec2(1.0, 1.0);

    float n = dot(x, hash1) + dot(y, hash2);
    float n2 = dot(z, hash1 + vec2(1.0, 0.0)) + dot(w, hash2 + vec2(1.0, 0.0));

    return mix(n, n2, f.x);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec2 p = uv * 10.0 + iTime * 0.5;
    p = warp(p);

    float noise = perlin(p);
    noise = smoothstep(0.0, 1.0, noise);

    vec3 color = vec3(noise);
    color = mix(vec3(0.8, 0.8, 0.8), vec3(0.2, 0.2, 0.2), noise);

    fragColor = vec4(color, 1.0);
}