void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime;

    // Calculate the pulsing wormhole effect
    float wormhole = sin((uv.x + t) * 10.0) * 0.5 + 0.5;
    float wormhole2 = sin((uv.y + t) * 10.0) * 0.5 + 0.5;

    // Combine the two wormholes
    float wormholeFinal = wormhole * wormhole2;

    // Color the wormhole
    vec3 col = vec3(wormholeFinal);

    // Add some noise to the wormhole
    col += sin((uv.x + t) * 10.0) * 0.1;
    col += sin((uv.y + t) * 10.0) * 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}