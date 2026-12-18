void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Phase offset for each color component
    vec3 p = vec3(
        sin(uv.x * 10.0 + t),
        sin(uv.y * 10.0 + t + 1.0),
        sin((uv.x + uv.y) * 10.0 + t + 2.0)
    );

    // Plasma effect
    float d = length(p);
    float a = smoothstep(0.0, 0.5, d);
    p = p * a;

    // Color
    vec3 c = mix(vec3(1.0), p, 0.5);

    // Output
    fragColor = vec4(c, 1.0);
}