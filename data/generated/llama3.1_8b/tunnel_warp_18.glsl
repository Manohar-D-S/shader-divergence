void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Polar coordinates
    float r = length(uv);
    float theta = atan(uv.y, uv.x);

    // Twist the polar coordinates
    theta += sin(iTime * 0.1) * r;

    // Map polar coordinates to screen coordinates
    vec2 pos = vec2(r * cos(theta), r * sin(theta));

    // Color based on distance from center
    float col = smoothstep(0.5, 0.9, r);

    // Add some noise to the color
    col += 0.1 * sin(pos.x * 10.0 + iTime * 0.1) * sin(pos.y * 10.0 + iTime * 0.1);

    // Output the final color
    fragColor = vec4(vec3(col), 1.0);
}