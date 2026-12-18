void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // Smoke plume parameters
    vec2 smokePos = vec2(0.5, 0.5);
    float smokeSpeed = 0.05;
    float smokeSpread = 0.1;

    // Calculate distance from smoke plume
    float d = distance(uv, smokePos);

    // Smoke density function
    float smokeDensity = smoothstep(smokeSpread, 0.0, d);

    // Color the smoke
    vec3 col = vec3(0.5, 0.5, 0.5);
    col *= 1.0 - smokeDensity;

    // Add some noise to the smoke
    col += 0.1 * sin((uv.x + t) * 10.0) * sin((uv.y + t) * 10.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}