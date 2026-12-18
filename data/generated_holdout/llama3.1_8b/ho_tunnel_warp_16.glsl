void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float t = iTime * 0.1;

    // Calculate tunnel position and size
    vec2 pos = vec2(sin(t), cos(t));
    float r = 0.5 + sin(t * 0.5) * 0.2;

    // Calculate tunnel color
    vec3 col = vec3(0.5, 0.5, 1.0); // Base color
    col += vec3(sin(t * 0.1), sin(t * 0.2), sin(t * 0.3)) * 0.5; // Neon glow

    // Calculate tunnel shape
    float d = length(pos - uv);
    float a = smoothstep(0.0, 0.1, d);
    col *= a;

    // Add some noise to the tunnel
    col += vec3(sin(pos.x * 10.0 + t), sin(pos.y * 10.0 + t), sin(pos.x * 10.0 + t)) * 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}