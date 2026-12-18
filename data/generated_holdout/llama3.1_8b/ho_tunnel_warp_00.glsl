void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    vec2 offset = vec2(sin(iTime), cos(iTime));
    vec2 pos = uv + offset;

    float r = length(pos - center);
    float a = atan(pos.y - center.y, pos.x - center.x);
    float b = atan(sin(a), cos(a));

    float c = sin(b + iTime);
    float d = sin(b + iTime + 0.1);
    float e = sin(b + iTime + 0.2);

    vec3 col = vec3(
        sin(c + r * 0.1),
        sin(d + r * 0.2),
        sin(e + r * 0.3)
    );

    col = mix(col, vec3(0.0), smoothstep(0.5, 0.7, r));

    fragColor = vec4(col, 1.0);
}