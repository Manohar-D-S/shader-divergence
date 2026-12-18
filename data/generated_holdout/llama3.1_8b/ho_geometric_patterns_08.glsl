void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    float time = iTime * 0.1;

    vec2 pos = vec2(sin(time + uv.x * 10.0), cos(time + uv.y * 10.0));
    pos = pos * 0.5 + 0.5;

    float angle = time + uv.x * 10.0;
    vec2 rot = vec2(cos(angle), sin(angle));
    vec2 offset = vec2(rot.x * pos.x, rot.y * pos.y);

    vec2 gridPos = floor(offset);
    vec2 gridUV = fract(offset);

    vec3 col = vec3(0.0);
    col += gridUV.x * vec3(1.0, 0.0, 0.0);
    col += gridUV.y * vec3(0.0, 1.0, 0.0);

    fragColor = vec4(col, 1.0);
}