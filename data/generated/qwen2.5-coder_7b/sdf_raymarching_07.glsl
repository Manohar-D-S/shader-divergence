// Shadertoy-style GLSL shader for a raymarched blobby metaball scene

// iTime: shader playback time (in seconds)
// iResolution: viewport resolution (in pixels)

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 10.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = 0.0;
    float d = 0.0;
    float p = 0.0;

    for (int i = 0; i < 32; i++) {
        vec3 pos = vec3(sin(t + uv.x * 2.0), cos(t + uv.y * 2.0), sin(t + uv.x * 2.0 + uv.y * 2.0));
        d = length(pos - ro);
        p = length(pos - ro) - 1.0;
        t += p * 0.1;
    }

    vec3 col = vec3(0.0);
    if (d < 0.01) {
        col = vec3(1.0, 0.0, 0.0);
    } else {
        col = vec3(0.0, 0.0, 1.0);
    }

    fragColor = vec4(col, 1.0);
}