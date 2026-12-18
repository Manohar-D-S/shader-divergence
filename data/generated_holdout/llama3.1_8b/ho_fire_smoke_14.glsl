void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1; // Scale time to make it slower

    // Flame height and width
    float flameHeight = 0.8;
    float flameWidth = 0.2;

    // Flame color
    vec3 flameColor = vec3(1.0, 0.5, 0.0);

    // Calculate flame position and size
    float flameX = uv.x * flameWidth;
    float flameY = uv.y * flameHeight;

    // Calculate flame intensity and color
    float flameIntensity = sin((flameX + time) * 10.0) * 0.5 + 0.5;
    vec3 flame = flameColor * flameIntensity;

    // Add some noise to the flame
    flame += sin((flameX + time) * 20.0 + uv.y * 10.0) * 0.1;

    // Add some gradient to the flame
    float gradient = smoothstep(0.0, 1.0, flameY);
    flame *= gradient;

    // Add some glow to the flame
    float glow = smoothstep(0.0, 1.0, flameY - 0.5);
    flame += glow * 0.2;

    // Output the final color
    fragColor = vec4(flame, 1.0);
}