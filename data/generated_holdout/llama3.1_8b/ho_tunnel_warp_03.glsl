void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    float radius = 0.4;
    float angle = atan(uv.y - center.y, uv.x - center.x);
    float distance = length(uv - center);
    float time = iTime * 0.1;

    float wave = sin((angle + time) * 10.0);
    float wave2 = sin((angle + time * 2.0) * 10.0);

    float wormhole = smoothstep(0.0, 0.1, distance - radius);
    wormhole *= 1.0 + wave * 0.5;
    wormhole *= 1.0 + wave2 * 0.2;

    vec3 color = vec3(0.5, 0.5, 0.5);
    color += vec3(wormhole, wormhole, wormhole) * 0.5;
    color += vec3(sin(time * 10.0), cos(time * 10.0), sin(time * 10.0)) * 0.2;

    fragColor = vec4(color, 1.0);
}