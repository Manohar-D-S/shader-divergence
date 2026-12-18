void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Seed for the noise function
    float seed = iTime * 0.1;

    // Calculate the distance to the nearest point
    float d = 0.0;
    for (int i = 0; i < 10; i++) {
        vec2 p = vec2(
            sin(iTime + float(i) * 0.1) * 0.5 + uv.x,
            cos(iTime + float(i) * 0.1) * 0.5 + uv.y
        );
        d = min(d, length(p));
    }

    // Calculate the color based on the distance
    vec3 col = vec3(
        smoothstep(0.0, 0.1, d),
        smoothstep(0.0, 0.1, d + 0.1),
        smoothstep(0.0, 0.1, d + 0.2)
    );

    // Output the final color
    fragColor = vec4(col, 1.0);
}