void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y coordinate

    vec2 dropPos = vec2(0.5, 0.5);
    float dropSize = 0.02;
    float dropSpeed = 0.5;

    // Calculate the distance from the current pixel to the drop position
    float dist = length(uv - dropPos);

    // Calculate the drop's opacity based on distance and time
    float opacity = smoothstep(dropSize, dropSize * 0.8, dist) * sin(iTime * dropSpeed);

    // Calculate the ripple effect
    float ripple = sin(iTime * 2.0 + uv.x * 10.0 + uv.y * 10.0) * 0.05;

    // Calculate the final color
    vec3 waterColor = vec3(0.0, 0.2, 0.5);
    vec3 dropColor = vec3(0.0, 0.8, 1.0);
    vec3 finalColor = mix(waterColor, dropColor, opacity + ripple);

    // Set the fragment color
    fragColor = vec4(finalColor, 1.0);
}