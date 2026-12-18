out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

float hash(vec2 p) {
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    float a = hash(i);
    float b = hash(i + vec2(1.0, 0.0));
    float c = hash(i + vec2(0.0, 1.0));
    float d = hash(i + vec2(1.0, 1.0));
    vec2 u = smoothstep(0.0, 1.0, f);
    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float angle = atan(uv.y, uv.x);
    float radius = length(uv);
    float scale = 1.0 + sin(iTime * 2.0 + angle * 10.0) * 0.2;

    vec2 polar = vec2(angle, radius * scale);
    vec2 cartesian = vec2(cos(polar.x) * polar.y, sin(polar.x) * polar.y);

    vec3 color = vec3(0.0);
    color.r = noise(cartesian * 10.0) * 0.5 + 0.5;
    color.g = noise(cartesian * 15.0) * 0.5 + 0.5;
    color.b = noise(cartesian * 20.0) * 0.5 + 0.5;

    color = mix(vec3(0.0), color, smoothstep(0.4, 0.6, radius));

    fragColor = vec4(color, 1.0);
}