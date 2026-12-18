void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    float dist = length(uv - center);
    float time = iTime * 0.1;
    float smoke = sin(dist * 10.0 + time) * 0.5 + 0.5;
    vec3 col = vec3(smoke);
    fragColor = vec4(col, 1.0);
}