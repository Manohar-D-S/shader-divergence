void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5; // center uv

    float time = iTime * 0.1; // adjust wave speed

    float wave = sin((uv.x + time) * 10.0);
    wave += sin((uv.y + time) * 10.0);
    wave *= 0.5; // scale wave amplitude

    vec3 col = vec3(wave + 1.0); // map wave to color

    // add some ocean color
    col += vec3(0.1, 0.2, 0.3);

    // add some depth cueing
    col *= 1.0 - (uv.y * 0.5);

    fragColor = vec4(col, 1.0);
}