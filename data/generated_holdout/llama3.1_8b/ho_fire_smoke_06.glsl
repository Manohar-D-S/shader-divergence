void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time since the start of the simulation
    float time = iTime;

    // Flame height and width
    float height = 2.0;
    float width = 1.0;

    // Flame color
    vec3 flameColor = vec3(1.0, 0.5, 0.0);

    // Calculate the flame's position and size
    float flameX = uv.x * width;
    float flameY = uv.y * height;

    // Calculate the flame's intensity and color
    float intensity = sin((flameX + time) * 10.0) * 0.5 + 0.5;
    vec3 color = flameColor * intensity;

    // Add some noise to the flame's color
    color += sin((flameX + flameY + time) * 20.0) * 0.1;

    // Output the final color
    fragColor = vec4(color, 1.0);
}