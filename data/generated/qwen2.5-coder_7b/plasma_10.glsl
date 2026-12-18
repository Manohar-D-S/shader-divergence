out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime; // Time in seconds
uniform vec2 iResolution; // Resolution of the output image

// Simple Perlin noise function
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    vec2 u = i + vec2(0.0, 1.0);
    vec2 v = i + vec2(1.0, 0.0);
    vec2 w = i + vec2(1.0, 1.0);
    float a = dot(f, vec2(12.9898, 78.233));
    float b = dot(u, vec2(12.9898, 78.233));
    float c = dot(v, vec2(12.9898, 78.233));
    float d = dot(w, vec2(12.9898, 78.233));
    return mix(mix(mix(sin(a) * cos(b), sin(b) * cos(c), f.x), mix(sin(c) * cos(d), sin(d) * cos(a), f.x), f.y), mix(mix(sin(b) * cos(a), sin(a) * cos(c), f.x), mix(sin(c) * cos(b), sin(b) * cos(a), f.x), f.y), f.y);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float t = iTime * 0.5;
    float r = length(uv);
    float theta = atan(uv.y, uv.x);
    float swirl = sin(theta * 10.0 + r * 10.0 + t) * 0.5 + 0.5;

    vec3 color = vec3(0.0);
    color.r = sin(theta * 10.0 + r * 10.0 + t + 0.0) * 0.5 + 0.5;
    color.g = sin(theta * 10.0 + r * 10.0 + t + 2.0) * 0.5 + 0.5;
    color.b = sin(theta * 10.0 + r * 10.0 + t + 4.0) * 0.5 + 0.5;

    color *= swirl;

    fragColor = vec4(color, 1.0);
}