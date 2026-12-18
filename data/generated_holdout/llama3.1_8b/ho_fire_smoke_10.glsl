void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 pos = uv * 2.0 - 1.0;
    float time = iTime * 0.1;

    float flameHeight = 0.5 + sin(pos.y + time) * 0.2;
    float flameWidth = 0.5 + sin(pos.x + time) * 0.2;

    vec3 color = vec3(1.0, 0.0, 0.0);
    color += vec3(sin(pos.y + time + 0.1), 0.0, 0.0) * 0.5;
    color += vec3(sin(pos.x + time + 0.2), 0.0, 0.0) * 0.2;

    if (pos.y < -flameHeight || pos.y > flameHeight || pos.x < -flameWidth || pos.x > flameWidth) {
        discard;
    }

    fragColor = vec4(color, 1.0);
}