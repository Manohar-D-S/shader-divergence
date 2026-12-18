void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to iResolution)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1;

    // Caustics
    vec2 causticsUV = vec2(
        uv.x + sin(time + uv.y * 10.0) * 0.1,
        uv.y + sin(time + uv.x * 10.0) * 0.1
    );

    // Water surface normal
    vec3 normal = vec3(
        sin(causticsUV.x * 3.14159),
        cos(causticsUV.y * 3.14159),
        0.0
    );

    // Water surface color
    vec3 color = vec3(
        0.1 + sin(causticsUV.x * 3.14159) * 0.5,
        0.2 + sin(causticsUV.y * 3.14159) * 0.5,
        0.3 + sin(causticsUV.x + causticsUV.y * 3.14159) * 0.5
    );

    // Glossy reflection
    vec3 reflection = vec3(
        0.0,
        0.0,
        1.0
    );

    // Final color
    vec3 finalColor = color + reflection * 0.5;

    // Output
    fragColor = vec4(finalColor, 1.0);
}