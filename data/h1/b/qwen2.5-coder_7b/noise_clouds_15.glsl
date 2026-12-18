void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based animation
    float time = iTime * 0.5;

    // Domain warping parameters
    float scale = 10.0;
    float frequency = 10.0;
    float amplitude = 0.1;

    // Domain warping
    vec2 warpedUv = uv * scale;
    warpedUv.x += sin(warpedUv.y * frequency + time) * amplitude;
    warpedUv.y += cos(warpedUv.x * frequency + time) * amplitude;

    // Marble-like noise
    vec3 noise = fract(sin(mod(vec3(dot(warpedUv, vec2(12.9898, 78.233)), dot(warpedUv, vec2(45.5432, 123.456)), dot(warpedUv, vec2(123.456, 45.5432))), 6.28318530718)) * 43758.5453);

    // Color manipulation
    vec3 color = noise;
    color = mix(color, vec3(0.8, 0.6, 0.4), abs(sin(time * 2.0)));

    // Output the final color
    fragColor = vec4(color, 1.0);
}