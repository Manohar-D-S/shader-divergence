void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Color gradient
    vec3 col = vec3(
        sin((uv.x + t) * 3.14),
        sin((uv.y + t) * 3.14 + 1.57),
        sin((uv.x + uv.y + t) * 3.14)
    );

    // Bloom effect
    float bloom = 0.0;
    vec2 bloomUV = uv + vec2(
        sin((t + uv.x) * 3.14) * 0.1,
        sin((t + uv.y) * 3.14) * 0.1
    );
    bloom = sin((bloomUV.x + bloomUV.y) * 3.14) * 0.5 + 0.5;

    // Final color
    col = mix(col, vec3(1.0), bloom);

    // Output to screen
    fragColor = vec4(col, 1.0);
}