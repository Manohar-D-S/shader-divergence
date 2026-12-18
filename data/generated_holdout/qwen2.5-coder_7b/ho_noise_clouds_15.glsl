void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based domain warping
    float time = iTime * 0.5;
    uv.x += sin(time + uv.y * 100.0) * 0.01;
    uv.y += cos(time + uv.x * 100.0) * 0.01;

    // Marbled noise
    float noise = 0.0;
    float scale = 100.0;
    for (int i = 0; i < 8; i++) {
        noise += abs(sin(uv.x * scale + uv.y * scale + time)) * 0.5;
        scale *= 2.0;
    }
    noise = fract(noise * 10.0);

    // Color mapping
    vec3 color = vec3(noise);
    color = mix(vec3(1.0, 1.0, 1.0), vec3(0.8, 0.8, 1.0), color);

    // Output the final color
    fragColor = vec4(color, 1.0);
}