void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    float dist = distance(uv, center);
    float wave = sin((dist * 10.0) + iTime * 0.1);
    vec3 col = vec3(wave, wave, wave);
    col = mix(vec3(0.0), col, step(0.5, dist));
    col = mix(vec3(1.0), col, step(dist, 0.9));
    fragColor = vec4(col, 1.0);
}