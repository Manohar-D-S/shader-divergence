void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based gradient
    float time = iTime * 0.5;
    float gradient = sin(uv.x * 10.0 + time) * cos(uv.y * 10.0 + time) * 0.5 + 0.5;

    // HDR values
    vec3 hdr = vec3(gradient);

    // Filmic tonemapping
    vec3 filmic = hdr * (hdr * (hdr * 6.2 + 0.5) + 0.0625) / (hdr * (hdr * 6.2 - 3.5) + 1.75);

    // SRGB gamma correction
    fragColor = vec4(pow(filmic, vec3(1.0 / 2.2)), 1.0);
}