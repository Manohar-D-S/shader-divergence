void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 color = vec3(0.0);

    // Cloud parameters
    float cloudScale = 10.0;
    float cloudSpeed = 0.5;

    // Time varying cloud pattern
    float time = iTime * cloudSpeed;

    // Generate a cloud pattern
    for (float y = -1.0; y <= 1.0; y += 0.2) {
        for (float x = -1.0; x <= 1.0; x += 0.2) {
            vec2 cloudUV = uv + vec2(x, y) * cloudScale;
            cloudUV.x += time;
            cloudUV.y += time * 0.5;

            // Perlin noise for cloud texture
            float noise = fract(sin(dot(cloudUV, vec2(12.9898, 78.233))) * 43758.5453);
            noise = smoothstep(0.0, 0.5, noise);

            // Add to the color
            color += noise * vec3(1.0, 1.0, 1.0);
        }
    }

    // Normalize the color
    color /= 4.0;

    // Output the color
    fragColor = vec4(color, 1.0);
}