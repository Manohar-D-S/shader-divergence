void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime * 0.1;
    vec2 res = iResolution.xy;

    // Smoke parameters
    float smokeDensity = 0.5;
    float smokeSpeed = 0.5;
    float smokeSize = 0.1;

    // Calculate smoke position and velocity
    vec2 smokePos = vec2(0.5, 0.5) + vec2(sin(time), cos(time)) * smokeSize;
    vec2 smokeVel = vec2(sin(time + 0.1), cos(time + 0.1)) * smokeSpeed;

    // Calculate distance from smoke plume
    float dist = length(uv - smokePos);

    // Calculate smoke density at current pixel
    float smoke = smoothstep(0.0, smokeSize, dist) * smokeDensity;

    // Color the smoke
    vec3 col = vec3(smoke, 0.0, 0.0);

    // Add some noise to the smoke
    col += 0.1 * sin(time + uv.x * 10.0 + uv.y * 20.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}