void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    float dist = length(uv - center);
    float wave = sin((dist * 10.0) + iTime * 0.1);
    vec3 col = vec3(wave, wave, wave);
    col = mix(col, vec3(0.0), smoothstep(0.4, 0.6, dist));
    col = mix(col, vec3(1.0), smoothstep(0.8, 0.9, dist));
    fragColor = vec4(col, 1.0);
}