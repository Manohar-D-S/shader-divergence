void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float time = iTime * 0.5;
    float scale = 0.5 + 0.5 * sin(time);

    // Distance from the center
    vec2 center = uv - 0.5;
    float dist = length(center);

    // Wormhole effect
    float angle = atan(center.y, center.x);
    float radius = dist * scale;
    vec2 pos = vec2(cos(angle) * radius, sin(angle) * radius);

    // Color based on distance and time
    vec3 color = vec3(0.0);
    color.r = sin(dist * 10.0 + time) * 0.5 + 0.5;
    color.g = sin(dist * 12.0 + time) * 0.5 + 0.5;
    color.b = sin(dist * 14.0 + time) * 0.5 + 0.5;

    // Output the color
    fragColor = vec4(color, 1.0);
}