void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 p = floor(uv*10.0);
    vec2 f = fract(uv*10.0);

    float noise = 0.0;
    for (int i = -1; i <= 1; i++) {
        for (int j = -1; j <= 1; j++) {
            vec2 n = p + vec2(i, j);
            float d = length(n - uv);
            noise += step(d, 0.5);
        }
    }

    float shift = sin(iTime * 10.0);
    noise = noise * 0.5 + 0.5 + shift * 0.5;

    vec3 col = vec3(noise);
    fragColor = vec4(col, 1.0);
}