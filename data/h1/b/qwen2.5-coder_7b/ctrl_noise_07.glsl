void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Normalize to [-1, 1]

    // Time-based domain warping
    float time = iTime * 0.5;
    uv.x += sin(time + uv.y * 10.0) * 0.1;
    uv.y += cos(time + uv.x * 10.0) * 0.1;

    // Marble-like noise
    float scale = 10.0;
    float noise = fract(sin(mod(dot(uv * scale, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);
    noise = abs(noise * 2.0 - 1.0); // Normalize to [0, 1]

    // Smooth the noise
    float smoothness = 0.5;
    float smoothNoise = mix(noise, fract(noise + smoothness), smoothness);

    // Color based on noise
    vec3 color = vec3(smoothNoise);

    // Slightly darken the edges
    float edge = smoothstep(0.0, 0.1, length(uv));
    color *= 1.0 - edge * 0.5;

    fragColor = vec4(color, 1.0);
}