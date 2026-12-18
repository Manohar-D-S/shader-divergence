void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1;

    // Color gradient
    vec3 col = vec3(
        sin((uv.x + time) * 10.0),
        sin((uv.y + time) * 10.0),
        sin((uv.x + uv.y + time) * 10.0)
    );

    // Bloom effect
    float bloom = 0.0;
    vec2 bloomUV = uv + vec2(
        sin((uv.x + time) * 10.0) * 0.1,
        sin((uv.y + time) * 10.0) * 0.1
    );
    bloom = length(bloomUV) * 0.5 + 0.5;

    // Combine color and bloom
    col = mix(col, vec3(1.0), bloom);

    // Output
    fragColor = vec4(col, 1.0);
}