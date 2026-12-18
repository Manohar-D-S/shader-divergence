void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and center the coordinates
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based zoom and pan
    float zoom = 1.0 + sin(iTime * 0.2) * 0.5;
    float panX = sin(iTime * 0.1) * 0.5;
    float panY = cos(iTime * 0.1) * 0.5;
    uv.x += panX;
    uv.y += panY;

    // Burning Ship fractal parameters
    vec2 z = vec2(0.0);
    vec2 c = uv;
    float iterations = 0.0;
    const int maxIterations = 100;

    for (int i = 0; i < maxIterations; i++) {
        z = vec2(abs(z.x * z.x) - abs(z.y * z.y), 2.0 * abs(z.x * z.y)) + c;
        if (length(z) > 2.0) {
            iterations = float(i);
            break;
        }
    }

    // Color mapping
    float t = iterations / float(maxIterations);
    vec3 color = vec3(0.0);
    color.r = smoothstep(0.0, 0.3, t);
    color.g = smoothstep(0.3, 0.6, t);
    color.b = smoothstep(0.6, 1.0, t);

    // Brightness and contrast
    color = mix(vec3(0.0), color, 0.5);
    color = mix(vec3(0.0), color, 0.5);

    // Output the final color
    fragColor = vec4(color, 1.0);
}