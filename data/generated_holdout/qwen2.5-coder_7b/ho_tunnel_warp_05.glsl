void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Warp-speed hyperspace tunnel effect
    float speed = 10.0 + sin(iTime * 2.0);
    float angle = uv.x * speed;
    float radius = uv.y * 2.0 - 1.0;
    float dist = length(vec2(cos(angle), sin(angle)) - uv.x);
    float tunnel = smoothstep(0.0, 0.1, dist);

    col = vec3(tunnel * 0.5 + 0.5);

    // Output to screen
    fragColor = vec4(col, 1.0);
}