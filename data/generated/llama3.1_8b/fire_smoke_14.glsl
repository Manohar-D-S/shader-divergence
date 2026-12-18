void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float t = iTime;
    vec2 res = iResolution.xy;

    // Flame parameters
    float flameWidth = 0.2;
    float flameHeight = 2.0;
    float flameSpeed = 0.5;

    // Calculate flame position and size
    float flameX = uv.x * res.x;
    float flameY = uv.y * res.y;
    float flameZ = sin(flameX * flameSpeed) * flameHeight;

    // Calculate flame color
    vec3 flameColor = vec3(
        sin(flameX * 10.0 + t * 0.1) * 0.5 + 0.5,
        sin(flameX * 20.0 + t * 0.2) * 0.5 + 0.5,
        sin(flameX * 30.0 + t * 0.3) * 0.5 + 0.5
    );

    // Calculate final color
    vec3 finalColor = flameColor * (1.0 - smoothstep(0.0, flameWidth, abs(flameX - res.x * 0.5)));
    finalColor *= (1.0 - smoothstep(0.0, flameHeight, abs(flameZ - res.y * 0.5)));

    // Output final color
    fragColor = vec4(finalColor, 1.0);
}