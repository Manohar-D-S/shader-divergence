void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;

    // Create a swirling effect
    uv.x += sin(uv.y * scale + time) * 0.1;
    uv.y += cos(uv.x * scale + time) * 0.1;

    // Create a rainbow effect
    float hue = fract(uv.x * 10.0 + uv.y * 10.0 + time);
    vec3 rainbow = vec3(
        smoothstep(0.0, 0.333, hue),
        smoothstep(0.333, 0.666, hue),
        smoothstep(0.666, 1.0, hue)
    );

    // Create a plasma effect
    float plasma = sin(uv.x * 100.0 + uv.y * 100.0 + time) * 0.5 + 0.5;
    plasma = pow(plasma, 2.0);

    // Combine the effects
    vec3 color = rainbow * plasma;

    // Output the final color
    fragColor = vec4(color, 1.0);
}