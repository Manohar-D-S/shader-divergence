void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y coordinate

    float time = iTime * 0.5; // Adjust the speed of the rain

    // Water surface
    float waterLevel = 0.5;
    float waterHeight = sin(uv.x * 10.0 + time) * 0.05 + waterLevel;

    // Rain drop effect
    float rainIntensity = 0.0;
    float rainDropSize = 0.01;
    float rainDropSpeed = 0.5;
    float rainDropFrequency = 10.0;

    for (float i = 0.0; i < 10.0; i++) {
        float dropX = sin(time + i * rainDropFrequency) * 0.1;
        float dropY = cos(time + i * rainDropFrequency) * 0.1;
        float dropDist = length(uv - vec2(dropX, dropY));
        if (dropDist < rainDropSize) {
            rainIntensity += 1.0 - dropDist / rainDropSize;
        }
    }

    // Combine water and rain effects
    float finalColor = smoothstep(waterLevel - 0.01, waterLevel, uv.y) + rainIntensity;

    // Output the final color
    fragColor = vec4(vec3(finalColor), 1.0);
}