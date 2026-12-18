out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime; // Time
uniform vec2 iResolution; // Resolution

// Perlin noise function
float pnoise(vec2 p, vec2 freq, vec2 r) {
    vec2 i = floor(p * freq);
    vec2 f = fract(p * freq);
    f = f * f * (3.0 - 2.0 * f);
    vec2 u = i + f;
    vec2 v = u + r;
    vec4 a = fract(sin(vec4(dot(u, vec2(127.1, 311.7)), dot(v, vec2(269.5, 183.3)))) * 43758.5453);
    return fract(a.x + a.y * 12345.6789 + a.z * 123456.789 + a.w * 1234567.89);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float noise = pnoise(uv * scale + time, vec2(1.0, 1.0), vec2(0.0, 1.0));
    noise += pnoise(uv * scale * 2.0 + time * 2.0, vec2(2.0, 2.0), vec2(1.0, 0.0));
    noise += pnoise(uv * scale * 4.0 + time * 4.0, vec2(4.0, 4.0), vec2(0.0, 1.0));
    noise /= 3.0;

    noise = smoothstep(-0.5, 0.5, noise);
    noise = pow(noise, 2.0);

    fragColor = vec4(vec3(noise), 1.0);
}