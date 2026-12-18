void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float t = iTime * 0.5;
    float speed = 0.5 + sin(t) * 0.5;

    // Parallax effect
    uv.x += sin(uv.y * 10.0 + t) * speed * 0.02;
    uv.y += cos(uv.x * 10.0 + t) * speed * 0.02;

    // Tunnel geometry
    float tunnelWidth = 0.3;
    float tunnelDepth = 0.5;
    float tunnelHeight = 0.5;
    float tunnelRadius = 0.2;

    // Distance from the center of the tunnel
    float dist = length(uv - vec2(0.5, 0.5));

    // Tunnel shape
    float tunnelShape = smoothstep(tunnelWidth - tunnelRadius, tunnelWidth + tunnelRadius, dist);

    // Neon color
    vec3 neonColor = vec3(0.0, 1.0, 1.0) * tunnelShape;

    // Brightness effect
    neonColor *= smoothstep(0.95, 1.0, tunnelShape);

    // Output the result
    fragColor = vec4(neonColor, 1.0);
}