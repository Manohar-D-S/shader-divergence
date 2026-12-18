void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Film grain
    float grain = sin(iTime * 10.0 + uv.x * 100.0) * 0.1;
    col += grain;

    // Chromatic aberration
    float ca = sin(iTime * 5.0 + uv.y * 50.0) * 0.05;
    col += vec3(ca, -ca, 0.0);

    // Color
    col += vec3(sin(iTime * 2.0 + uv.x * 20.0), sin(iTime * 3.0 + uv.y * 30.0), sin(iTime * 4.0 + uv.x * 40.0));

    // Output
    fragColor = vec4(col, 1.0);
}