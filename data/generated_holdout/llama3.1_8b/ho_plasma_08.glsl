void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    float time = iTime * 0.1;

    float freq = 10.0;
    float amp = 0.5 + sin(time * freq) * 0.2;
    float phase = sin(time * 2.0) * 3.14;

    vec3 col = vec3(
        sin((uv.x + phase) * freq) * amp,
        sin((uv.y + phase) * freq) * amp,
        sin((uv.x + uv.y + phase) * freq) * amp
    );

    fragColor = vec4(col, 1.0);
}