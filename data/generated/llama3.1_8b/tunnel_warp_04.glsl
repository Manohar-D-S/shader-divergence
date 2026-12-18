void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for animation
    float t = iTime * 0.1;

    // Calculate the tunnel's position and rotation
    vec2 pos = vec2(sin(t), cos(t));
    float rot = sin(t * 0.5);

    // Calculate the tunnel's walls
    vec2 wall1 = pos + vec2(sin(rot), cos(rot));
    vec2 wall2 = pos - vec2(sin(rot), cos(rot));

    // Calculate the distance from the camera to the tunnel
    float dist = length(uv - wall1);

    // Calculate the color based on distance and rotation
    vec3 col = vec3(
        sin(dist * 10.0 + t),
        cos(dist * 10.0 + t),
        sin(dist * 10.0 + t)
    );

    // Add some noise to the color
    col += 0.1 * sin((dist * 10.0 + t) * 12.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}