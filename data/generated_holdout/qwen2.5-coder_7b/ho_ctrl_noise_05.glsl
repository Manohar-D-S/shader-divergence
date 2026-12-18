void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    vec3 color = vec3(0.0);
    float time = iTime * 0.5;

    for (int i = 0; i < 10; i++) {
        vec2 noiseUv = uv + vec2(sin(time + float(i) * 0.1), cos(time + float(i) * 0.1)) * 0.1;
        float noise = fract(sin(noiseUv.x * 12.9898 + noiseUv.y * 78.233) * 43758.5453);
        noise = smoothstep(0.0, 0.5, noise);
        color += noise * vec3(1.0, 1.0, 1.0) * (0.5 + 0.5 * sin(time + float(i) * 0.2));
    }

    color = clamp(color, 0.0, 1.0);
    fragColor = vec4(color, 1.0);
}