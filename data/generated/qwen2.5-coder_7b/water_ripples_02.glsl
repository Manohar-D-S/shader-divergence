void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y coordinate

    float time = iTime * 0.5; // Adjust the speed of the rain

    // Create a grid of rain drops
    float dropSize = 0.01;
    float dropSpacing = 0.02;
    float dropCount = iResolution.x / dropSpacing;

    vec2 dropPos = vec2(
        fract(uv.x * dropCount),
        fract(uv.y * dropCount)
    ) * dropSpacing;

    // Calculate the distance from the current pixel to the drop position
    vec2 dropDir = dropPos - uv;
    float dropDist = length(dropDir);

    // Calculate the drop's size based on distance
    float dropAlpha = smoothstep(dropSize, dropSize * 2.0, dropDist);

    // Add some randomness to the drop's position
    dropDir += vec2(
        sin(time + dropPos.x * 100.0) * 0.01,
        cos(time + dropPos.y * 100.0) * 0.01
    );

    // Calculate the drop's final position
    vec2 dropFinalPos = uv + dropDir * dropDist * 0.1;

    // Sample the water color
    vec3 waterColor = vec3(0.0, 0.2, 0.3);

    // Add the drop effect to the water
    fragColor = vec4(waterColor, dropAlpha);
}