void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float t = iTime * 0.1;

    // Wormhole tunnel parameters
    float radius = 0.5;
    float speed = 2.0;

    // Calculate distance from center of tunnel
    float d = length(uv - 0.5);

    // Calculate color based on distance and time
    float c = sin((d - t) * speed) * 0.5 + 0.5;
    vec3 col = vec3(c, c, c);

    // Add some noise to create a more interesting effect
    float n = sin((d + t) * 10.0) * 0.1;
    col += vec3(n, n, n);

    // Add some glow to the tunnel
    float glow = smoothstep(0.4, 0.6, d);
    col += vec3(glow, glow, glow) * 0.5;

    // Output the final color
    fragColor = vec4(col, 1.0);
}