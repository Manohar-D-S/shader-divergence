void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for animation
    float t = iTime * 0.1;

    // Calculate the polygon's radius and angle
    float r = 0.0;
    float a = 0.0;
    for (int i = 0; i < 10; i++) {
        r = length(uv);
        a = atan(uv.y, uv.x) + t * float(i);
        if (r > 0.9) break;
    }

    // Calculate the polygon's color
    vec3 col = vec3(
        sin(r * 10.0 + a * 2.0),
        sin(r * 10.0 + a * 4.0),
        sin(r * 10.0 + a * 6.0)
    );

    // Output the final color
    fragColor = vec4(col, 1.0);
}