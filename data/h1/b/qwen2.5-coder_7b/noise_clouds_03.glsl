void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based domain warping
    float time = iTime * 0.5;
    uv.x += sin(uv.y * 10.0 + time) * 0.05;
    uv.y += cos(uv.x * 10.0 + time) * 0.05;

    // Domain warping with noise
    float noise = fract(sin(mod(dot(uv, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);
    uv.x += noise * 0.02;
    uv.y += noise * 0.02;

    // Marble-like pattern
    float marble = sin(uv.x * 10.0 + uv.y * 10.0 + time) * 0.5 + 0.5;
    marble = smoothstep(0.4, 0.6, marble);

    // Color based on marble pattern
    vec3 color = vec3(marble);

    // Output the final color
    fragColor = vec4(color, 1.0);
}