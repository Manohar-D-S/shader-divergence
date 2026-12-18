void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    // Glow effect
    float glow = 0.0;
    glow += sin(uv.x * 10.0 + time) * 0.1;
    glow += cos(uv.y * 10.0 - time) * 0.1;
    glow += sin(uv.x * 15.0 + uv.y * 15.0 + time) * 0.05;
    glow += cos(uv.x * 20.0 - uv.y * 20.0 - time) * 0.05;

    // Smoke effect
    float smoke = 0.0;
    smoke += sin(uv.x * 50.0 + time * 2.0) * 0.05;
    smoke += cos(uv.y * 50.0 - time * 2.0) * 0.05;
    smoke += sin(uv.x * 60.0 + uv.y * 60.0 + time * 2.0) * 0.025;
    smoke += cos(uv.x * 70.0 - uv.y * 70.0 - time * 2.0) * 0.025;

    // Combine glow and smoke
    float finalColor = glow + smoke;

    // Color mapping
    vec3 color = vec3(0.0, 0.0, 0.0);
    if (finalColor > 0.0) {
        color = vec3(1.0, 0.5, 0.0) * finalColor;
    }

    // Output the final color
    fragColor = vec4(color, 1.0);
}