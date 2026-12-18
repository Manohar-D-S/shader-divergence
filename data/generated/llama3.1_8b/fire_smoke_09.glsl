void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    float time = iTime * 0.1;

    // Calculate distance from center
    float dist = length(uv - center);

    // Calculate height of smoke plume
    float height = sin(dist * 10.0 + time) * 0.5 + 0.5;

    // Calculate color of smoke plume
    vec3 color = vec3(0.5, 0.5, 0.5);
    color += vec3(sin(dist * 10.0 + time + 1.0), sin(dist * 10.0 + time + 2.0), sin(dist * 10.0 + time + 3.0)) * 0.5;

    // Add some noise to the color
    color += vec3(sin(time + fragCoord.x * 10.0), sin(time + fragCoord.y * 10.0), sin(time + fragCoord.x * 10.0 + fragCoord.y * 10.0)) * 0.1;

    // Output the final color
    fragColor = vec4(color, 1.0);
}