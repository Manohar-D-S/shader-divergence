void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float t = iTime * 0.1;

    // Flame parameters
    float flameWidth = 0.2;
    float flameHeight = 0.8;
    float flameSpeed = 0.5;

    // Calculate flame position and size
    float flameX = uv.x + sin(t + uv.y * 10.0) * flameWidth * 0.5;
    float flameY = uv.y + sin(t + uv.x * 10.0) * flameHeight * 0.5;

    // Calculate flame color
    vec3 flameColor = vec3(
        sin(flameX * 10.0 + t) * 0.5 + 0.5,
        sin(flameY * 10.0 + t) * 0.5 + 0.5,
        sin((flameX + flameY) * 10.0 + t) * 0.5 + 0.5
    );

    // Add some noise to the flame color
    flameColor += sin((flameX + flameY) * 100.0 + t) * 0.1;

    // Calculate final color
    vec3 col = vec3(0.0);
    if (flameX > 0.0 && flameX < 1.0 && flameY > 0.0 && flameY < 1.0) {
        col = flameColor;
    }

    // Output final color
    fragColor = vec4(col, 1.0);
}