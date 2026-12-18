void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime * 0.1; // adjust this value to change animation speed
    vec2 res = iResolution.xy;

    // Polar coordinates
    float r = length(uv);
    float theta = atan(uv.y, uv.x);

    // Twist the polar coordinates
    float twist = sin(theta + time);
    r = r * (1.0 + twist * 0.1); // adjust this value to change twist amount

    // Map polar coordinates to screen coordinates
    vec2 screenUV = vec2(r * cos(theta), r * sin(theta));

    // Color based on distance from center
    float dist = length(screenUV);
    vec3 col = vec3(sin(dist * 10.0), cos(dist * 10.0), 0.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}