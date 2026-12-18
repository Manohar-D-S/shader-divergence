void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Calculate the time since the last frame
    float dt = iTime - iTimePrev;
    iTimePrev = iTime;

    // Simulate raindrops
    float rainDropSize = 0.1;
    float rainDropSpeed = 0.5;
    float rainDropCount = 10.0;
    float rainDropTimer = 0.0;

    for (int i = 0; i < int(rainDropCount); i++) {
        float rainDropX = sin(i * 0.1 + iTime) * 0.5 + 0.5;
        float rainDropY = cos(i * 0.1 + iTime) * 0.5 + 0.5;
        float rainDropTimerLocal = rainDropTimer + i * 0.1;

        // Calculate the distance between the raindrop and the current pixel
        float dist = distance(uv, vec2(rainDropX, rainDropY));

        // Draw the raindrop if it's close enough
        if (dist < rainDropSize) {
            // Calculate the color of the raindrop
            col += vec3(0.5, 0.5, 1.0) * (1.0 - dist / rainDropSize);
        }
    }

    // Draw the water surface
    col += vec3(0.1, 0.1, 0.2);

    // Add some noise to the water surface
    col += 0.1 * sin(uv.x * 10.0 + iTime) * vec3(0.1, 0.1, 0.2);

    // Output the final color
    fragColor = vec4(col, 1.0);
}