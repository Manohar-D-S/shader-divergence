void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 tileUV = floor(uv) * 2.0;
    vec2 tileOffset = fract(uv) * 2.0;

    vec3 col = vec3(0.0);

    if (tileUV.x < 0.5 && tileUV.y < 0.5) {
        col = vec3(1.0, 1.0, 1.0);
    } else if (tileUV.x < 0.5) {
        col = vec3(1.0, 0.0, 0.0);
    } else if (tileUV.y < 0.5) {
        col = vec3(0.0, 1.0, 0.0);
    } else {
        col = vec3(0.0, 0.0, 1.0);
    }

    if (tileOffset.x < 0.5 && tileOffset.y < 0.5) {
        col = vec3(0.5, 0.5, 0.5);
    }

    col = mix(col, vec3(0.0), sin(iTime * 10.0) * 0.5 + 0.5);

    fragColor = vec4(col, 1.0);
}