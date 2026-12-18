// Soft FBM Cloud Layers Shader
// Based on Shadertoy template and FBM implementation

// Define constants
const int octaves = 8;
const float persistence = 0.5;
const float lacunarity = 2.0;
const float scale = 100.0;

// Simplex noise function
float snoise(vec3 p) {
    vec3 s = floor(p + dot(p, vec3(1.0, 2.0, 3.0)));
    vec3 x = p - s + dot(s, vec3(1.0/3.0, 2.0/3.0, 3.0/3.0));
    vec3 u = smoothstep(0.0, 1.0, x);
    vec3 w = 1.0 - u;
    vec3 f = fract(s);
    f = f * f * (3.0 - 2.0 * f);
    vec3 n = s + f;
    vec3 g = s + 1.0 - f;
    vec3 h = s + 2.0 - f;
    vec3 o = s + 3.0 - f;
    vec3 u0 = u.x * u.y * u.z;
    vec3 u1 = u.x * u.y * (1.0 - u.z);
    vec3 u2 = u.x * (1.0 - u.y) * u.z;
    vec3 u3 = u.x * (1.0 - u.y) * (1.0 - u.z);
    vec3 u4 = (1.0 - u.x) * u.y * u.z;
    vec3 u5 = (1.0 - u.x) * u.y * (1.0 - u.z);
    vec3 u6 = (1.0 - u.x) * (1.0 - u.y) * u.z;
    vec3 u7 = (1.0 - u.x) * (1.0 - u.y) * (1.0 - u.z);
    vec3 n0 = dot(vec3(n), vec3(1.0, 2.0, 3.0));
    vec3 n1 = dot(vec3(g), vec3(1.0, 2.0, 3.0));
    vec3 n2 = dot(vec3(h), vec3(1.0, 2.0, 3.0));
    vec3 n3 = dot(vec3(o), vec3(1.0, 2.0, 3.0));
    vec3 n4 = dot(vec3(n + vec3(1.0, 0.0, 0.0)), vec3(1.0, 2.0, 3.0));
    vec3 n5 = dot(vec3(g + vec3(1.0, 0.0, 0.0)), vec3(1.0, 2.0, 3.0));
    vec3 n6 = dot(vec3(h + vec3(1.0, 0.0, 0.0)), vec3(1.0, 2.0, 3.0));
    vec3 n7 = dot(vec3(o + vec3(1.0, 0.0, 0.0)), vec3(1.0, 2.0, 3.0));
    vec3 n8 = dot(vec3(n + vec3(0.0, 1.0, 0.0)), vec3(1.0, 2.0, 3.0));
    vec3 n9 = dot(vec3(g + vec3(0.0, 1.0, 0.0)), vec3(1.0, 2.0, 3.0));
    vec3 n10 = dot(vec3(h + vec3(0.0, 1.0, 0.0)), vec3(1.0, 2.0, 3.0));
    vec3 n11 = dot(vec3(o + vec3(0.0, 1.0, 0.0)), vec3(1.0, 2.0, 3.0));
    vec3 n12 = dot(vec3(n + vec3(0.0, 0.0, 1.0)), vec3(1.0, 2.0, 3.0));
    vec3 n13 = dot(vec3(g + vec3(0.0, 0.0, 1.0)), vec3(1.0, 2.0, 3.0));
    vec3 n14 = dot(vec3(h + vec3(0.0, 0.0, 1.0)), vec3(1.0, 2.0, 3.0));
    vec3 n15 = dot(vec3(o + vec3(0.0, 0.0, 1.0)), vec3(1.0, 2.0, 3.0));
    return dot(vec3(u0, u1, u2) * n0, vec3(1.0, 2.0, 3.0)) +
           dot(vec3(u3, u4, u5) * n1, vec3(1.0, 2.0, 3.0)) +
           dot(vec3(u6, u7, u8) * n2, vec3(1.0, 2.0, 3.0)) +
           dot(vec3(u9, u10, u11) * n3, vec3(1.0, 2.0, 3.0)) +
           dot(vec3(u12, u13, u14) * n4, vec3(1.0, 2.0, 3.0)) +
           dot(vec3(u15, u16, u17) * n5, vec3(1.0, 2.0, 3.0)) +
           dot(vec3(u18, u19, u20) * n6, vec3(1.0, 2.0, 3.0)) +
           dot(vec3(u21, u22, u23) * n7, vec3(1.0, 2.0, 3.0));
}

// FBM function
float fbm(vec3 p) {
    float sum = 0.0;
    float amp = 1.0;
    float freq = 1.0;
    for (int i = 0; i < octaves; i++) {
        sum += amp * snoise(p * freq);
        amp *= persistence;
        freq *= lacunarity;
    }
    return sum;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 p = vec3(uv, iTime * 0.5);
    float cloud = fbm(p) * 0.5 + 0.5;
    cloud = smoothstep(0.0, 1.0, cloud);

    vec3 color = vec3(cloud);
    color = mix(vec3(1.0, 1.0, 1.0), vec3(0.8, 0.8, 1.0), cloud);
    color = pow(color, vec3(1.0 / 2.2));

    fragColor = vec4(color, 1.0);
}