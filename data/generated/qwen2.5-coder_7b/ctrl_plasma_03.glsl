void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5; // Center the origin at the center of the screen

    // Time-based parameters
    float t = iTime * 0.5; // Slow down the effect

    // Plasma effect parameters
    float scale = 100.0;
    float speed = 0.1;
    float intensity = 0.5;

    // Plasma field calculation
    float x = uv.x * scale + t * speed;
    float y = uv.y * scale + t * speed;
    float r = sin(x) * cos(y) * 10.0;
    float g = cos(x) * sin(y) * 10.0;
    float b = sin(x + y) * cos(x - y) * 10.0;

    // Normalize and scale the colors
    vec3 color = vec3(r, g, b);
    color = clamp(color, 0.0, 1.0);
    color = pow(color, vec3(2.2)); // Gamma correction

    // Neon effect
    float glow = smoothstep(0.9, 1.0, length(color));
    color += glow * vec3(0.0, 1.0, 0.0); // Green neon glow

    // Output the final color
    fragColor = vec4(color, 1.0);
}