void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec2 z = uv;
    vec2 c = uv;
    float iterations = 0.0;
    float maxIterations = 100.0;

    for (float i = 0.0; i < maxIterations; i++) {
        float x = z.x * z.x - z.y * z.y + c.x;
        float y = 2.0 * z.x * z.y + c.y;
        z = vec2(x, y);

        if (length(z) > 2.0) {
            iterations = i;
            break;
        }
    }

    float brightness = 1.0 - (iterations / maxIterations);
    brightness = pow(brightness, 2.0);

    vec3 color = vec3(brightness, brightness * 0.5, brightness * 0.2);
    color = mix(color, vec3(1.0, 0.5, 0.2), sin(iTime * 2.0) * 0.5 + 0.5);

    fragColor = vec4(color, 1.0);
}