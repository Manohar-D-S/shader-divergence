void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y coordinate

    // Time-based animation
    float time = iTime * 0.5;

    // Flame parameters
    float flameHeight = 0.5;
    float flameWidth = 0.1;
    float flameSpeed = 0.1;

    // Calculate the distance from the center
    vec2 center = vec2(0.5, 0.5);
    float dist = length(uv - center);

    // Calculate the flame intensity
    float intensity = smoothstep(flameHeight - flameWidth, flameHeight + flameWidth, dist);
    intensity = pow(intensity, 2.0); // Increase the intensity for a more dramatic effect

    // Animate the flame
    float animation = sin(time + dist * flameSpeed) * 0.5 + 0.5;
    intensity *= animation;

    // Color the flame
    vec3 color = vec3(1.0, 0.5, 0.0) * intensity;

    // Set the fragment color
    fragColor = vec4(color, 1.0);
}