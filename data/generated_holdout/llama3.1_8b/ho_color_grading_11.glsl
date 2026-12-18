void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Color grading
    col += sin(iTime * 10.0 + uv.x * 10.0) * 0.1;
    col += cos(iTime * 5.0 + uv.y * 5.0) * 0.2;
    col += sin(iTime * 2.0 + uv.x * 2.0 + uv.y * 2.0) * 0.3;

    // Bloom
    float bloom = 0.0;
    vec2 bloomUV = (uv + vec2(sin(iTime * 2.0), cos(iTime * 2.0))) * 0.1;
    bloom = smoothstep(0.0, 0.1, length(bloomUV - vec2(0.5, 0.5)));
    col += bloom * 0.5;

    // Output
    fragColor = vec4(col, 1.0);
}