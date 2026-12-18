void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based domain warping
    float time = iTime * 0.5;
    uv.x += sin(time + uv.y * 10.0) * 0.05;
    uv.y += cos(time + uv.x * 10.0) * 0.05;

    // Marble-like noise
    float noise = fract(sin(mod(dot(uv, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);
    noise = smoothstep(0.2, 0.8, noise);

    // Color based on noise
    vec3 color = vec3(noise);

    // Output to screen
    fragColor = vec4(color, 1.0);
}