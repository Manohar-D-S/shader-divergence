void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    // Calculate the distance from the center
    float dist = length(uv);

    // Calculate the height of the plume
    float height = smoothstep(0.0, 0.5, dist) * 0.5 + 0.5;

    // Animate the plume
    float plume = sin(uv.x * 10.0 + time) * 0.5 + 0.5;

    // Combine the height and plume to create the final color
    vec3 color = vec3(0.8, 0.8, 0.8) * plume * height;

    // Add some ambient light
    color += vec3(0.1, 0.1, 0.1);

    // Apply a simple fog effect
    float fog = smoothstep(0.8, 1.0, dist);
    color = mix(color, vec3(0.1, 0.1, 0.1), fog);

    fragColor = vec4(color, 1.0);
}