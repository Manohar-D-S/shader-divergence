void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time variable
    float time = iTime * 0.1;

    // Flame parameters
    float flameScale = 0.5;
    float flameSpeed = 2.0;
    float flameBrightness = 1.0;

    // Calculate flame position and size
    vec2 flamePos = vec2(sin(time + uv.x * 10.0), cos(time + uv.y * 10.0));
    float flameSize = sin(time + uv.x * 5.0) * 0.5 + 0.5;

    // Calculate flame color
    vec3 flameColor = vec3(
        sin(flamePos.x * flameScale + time) * 0.5 + 0.5,
        sin(flamePos.y * flameScale + time) * 0.5 + 0.5,
        sin(flamePos.x * flameScale + time + 1.0) * 0.5 + 0.5
    );

    // Add some noise to the flame color
    flameColor += sin(flamePos.x * flameScale + time + uv.x * 10.0) * 0.1;
    flameColor += sin(flamePos.y * flameScale + time + uv.y * 10.0) * 0.1;

    // Brighten the flame color
    flameColor *= flameBrightness;

    // Add some ambient light
    vec3 ambient = vec3(0.2, 0.2, 0.2);
    flameColor += ambient;

    // Output the final color
    fragColor = vec4(flameColor, 1.0);
}