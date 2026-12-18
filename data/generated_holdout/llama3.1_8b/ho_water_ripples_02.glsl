void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Calculate the time since the last raindrop landed
    float timeSinceLastDrop = iTime * 10.0;

    // Calculate the probability of a raindrop landing
    float dropProb = sin(timeSinceLastDrop) * 0.5 + 0.5;

    // If a raindrop lands, calculate its position and color
    if (random(uv) < dropProb) {
        vec2 dropPos = uv + vec2(sin(timeSinceLastDrop), cos(timeSinceLastDrop)) * 0.1;
        col = vec3(0.5, 0.5, 0.5); // Raindrop color
        // Add some noise to the drop position to make it look more realistic
        col += sin(dropPos.x * 10.0 + iTime) * 0.1;
        col += sin(dropPos.y * 10.0 + iTime) * 0.1;
    }

    // Add some water surface reflection
    col += vec3(0.2, 0.2, 0.2) * (1.0 - col);

    // Output the final color
    fragColor = vec4(col, 1.0);
}