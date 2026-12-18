void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 col = vec3(0.0);

    // Clouds
    float freq = 10.0;
    float amp = 0.5;
    float off = iTime * 0.1;
    float cloud = sin((uv.x + off) * freq) * amp;
    col += vec3(cloud, cloud, cloud);

    // Cloud edges
    float edge = smoothstep(0.2, 0.8, cloud);
    col += vec3(edge, edge, edge) * 0.5;

    // Sky
    col += vec3(0.2, 0.4, 0.8);

    // Sun
    vec2 sunPos = vec2(0.5, 0.5);
    float sunDist = length(uv - sunPos);
    float sunIntensity = smoothstep(0.1, 0.5, sunDist);
    col += vec3(1.0, 1.0, 1.0) * sunIntensity;

    // Fog
    float fog = smoothstep(0.0, 0.5, sunDist);
    col *= 1.0 - fog;

    fragColor = vec4(col, 1.0);
}