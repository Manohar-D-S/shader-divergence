void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime * 0.1; // adjust this value to change the animation speed
    vec2 res = iResolution.xy;

    // Calculate the fire's position and size
    vec2 firePos = vec2(0.5, 0.5);
    float fireSize = 0.2;

    // Calculate the flame's position and size
    vec2 flamePos = firePos + vec2(sin(time * 0.1), cos(time * 0.1)) * fireSize * 0.5;
    float flameSize = fireSize * 0.5;

    // Calculate the color of the fire
    vec3 fireColor = vec3(1.0, 0.5, 0.0);

    // Calculate the color of the flame
    vec3 flameColor = vec3(1.0, 1.0, 0.0);
    flameColor *= sin(time * 0.1 + uv.x * 10.0) * 0.5 + 0.5; // flicker effect

    // Calculate the final color
    vec3 col = vec3(0.0);
    col += fireColor * (1.0 - smoothstep(flamePos.x - flameSize, flamePos.x + flameSize, uv.x)) *
           (1.0 - smoothstep(flamePos.y - flameSize, flamePos.y + flameSize, uv.y));
    col += flameColor * smoothstep(flamePos.x - flameSize, flamePos.x + flameSize, uv.x) *
           smoothstep(flamePos.y - flameSize, flamePos.y + flameSize, uv.y);

    // Output the final color
    fragColor = vec4(col, 1.0);
}