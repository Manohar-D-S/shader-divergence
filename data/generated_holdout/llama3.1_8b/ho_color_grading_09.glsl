void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Film grain
    float grain = sin(iTime * 10.0) * 0.1;
    col += grain * 0.1;

    // Chromatic aberration
    float ca = sin(iTime * 5.0) * 0.1;
    col += ca * vec3(0.0, 0.0, 1.0);

    // Color
    col += sin(iTime * 2.0) * 0.5;
    col += sin(iTime * 3.0) * 0.3;
    col += sin(iTime * 4.0) * 0.2;

    // Output
    fragColor = vec4(col, 1.0);
}