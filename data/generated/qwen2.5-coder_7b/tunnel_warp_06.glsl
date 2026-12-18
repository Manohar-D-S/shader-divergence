void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Polar coordinates
    float angle = atan(uv.x - 0.5, uv.y - 0.5);
    float radius = length(uv - 0.5);

    // Twist factor
    float twist = sin(angle * 10.0 + iTime * 2.0) * 0.1;

    // Adjust angle for twist
    angle += twist;

    // Convert back to Cartesian coordinates
    vec2 polar = vec2(cos(angle) * radius, sin(angle) * radius);

    // Scale and offset to fit the screen
    polar = polar * 2.0 - 1.0;

    // Color based on distance from center
    float dist = length(polar);
    vec3 color = vec3(0.5 + 0.5 * sin(dist * 10.0 + iTime), 0.5 + 0.5 * cos(dist * 10.0 + iTime), 0.5 + 0.5 * sin(dist * 10.0 + iTime + 2.0));

    // Output the final color
    fragColor = vec4(color, 1.0);
}