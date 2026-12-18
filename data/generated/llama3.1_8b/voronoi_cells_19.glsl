void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-dependent Worley noise parameters
    float t = iTime * 0.1;
    float scale = 0.1 + sin(t) * 0.1;
    float speed = 1.0 + sin(t * 2.0) * 0.5;

    // Calculate Worley noise cell coordinates
    vec2 cell = floor(uv * scale);
    vec2 cellUV = fract(uv * scale);

    // Calculate distance to nearest cell center
    float dist = length(cellUV);

    // Animate cell movement
    cell += vec2(sin(t * speed), cos(t * speed)) * 0.01;

    // Calculate final color based on distance to cell center
    vec3 col = vec3(1.0 - smoothstep(0.0, 0.1, dist));

    // Output final color
    fragColor = vec4(col, 1.0);
}