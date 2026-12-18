void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalize pixel coordinates to [0,1]
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based flickering effect
    float flicker = sin(iTime * 10.0) * 0.1 + 0.9;

    // Create a radial gradient for the fire
    float dist = length(uv - 0.5);
    float fireIntensity = smoothstep(0.2, 0.3, dist) * flicker;

    // Add some noise for a more realistic effect
    vec2 noiseUV = uv * 10.0 + iTime * 2.0;
    float noise = fract(sin(mod(dot(noiseUV, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);

    // Combine the fire intensity and noise
    vec3 fireColor = vec3(1.0, 0.6, 0.2) * fireIntensity * (1.0 + noise * 0.2);

    // Set the final color
    fragColor = vec4(fireColor, 1.0);
}