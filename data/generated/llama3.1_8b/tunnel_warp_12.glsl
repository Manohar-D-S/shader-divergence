void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // Tunnel parameters
    float radius = 0.5;
    float speed = 0.5;

    // Calculate tunnel position and rotation
    float angle = sin(t) * 3.14159 * 2.0;
    vec2 pos = vec2(cos(angle), sin(angle)) * radius;

    // Calculate distance from center of tunnel
    float dist = length(uv - pos);

    // Calculate color based on distance and time
    float col = smoothstep(0.0, 0.1, dist) * (sin(t + dist * 0.1) + 1.0);
    col = mix(col, 0.0, step(0.5, dist));

    // Output color
    fragColor = vec4(vec3(col), 1.0);
}