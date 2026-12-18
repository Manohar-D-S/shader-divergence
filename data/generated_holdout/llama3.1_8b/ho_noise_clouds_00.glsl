void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    float time = iTime * 0.1;

    float freq = 0.1;
    float amp = 0.5;
    float lacunarity = 2.0;
    float gain = 0.5;

    float fbm = 0.0;
    for (int i = 0; i < 6; i++) {
        fbm += abs(sin((uv.x + time + i * freq) * lacunarity + i * gain));
        freq *= lacunarity;
        amp *= gain;
    }

    col = vec3(fbm * amp);

    if (fbm > 0.5) {
        col = vec3(1.0);
    }

    fragColor = vec4(col, 1.0);
}