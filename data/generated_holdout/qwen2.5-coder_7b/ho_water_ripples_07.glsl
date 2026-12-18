void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float speed = 0.1;
    float scale = 0.1;

    float wave1 = sin(uv.x * scale + time * speed) * 0.5 + 0.5;
    float wave2 = sin(uv.y * scale + time * speed * 1.2) * 0.5 + 0.5;
    float wave3 = sin(uv.x * scale * 2.0 + time * speed * 0.8) * 0.5 + 0.5;

    float height = (wave1 + wave2 + wave3) * 0.3;

    vec3 color = vec3(0.0, 0.0, 1.0) * height;

    fragColor = vec4(color, 1.0);
}