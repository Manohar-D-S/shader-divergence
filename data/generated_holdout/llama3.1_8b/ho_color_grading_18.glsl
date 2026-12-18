void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Filmic tone mapping (based on the ACES filmic curve)
    float exposure = 1.0;
    float base = 1.0;
    float white = 1.0;
    float black = 0.0;
    float curve = pow((uv.x + uv.y) * 0.5 + 1.0, 1.0 / 1.2);
    float toneMapped = base + (white - base) * curve;

    // HDR gradient
    float gradient = mix(black, white, (uv.x + uv.y) * 0.5 + 0.5);

    // Combine filmic tone mapping and HDR gradient
    float final = toneMapped * gradient;

    // Add some animation
    final += sin(iTime * 10.0) * 0.1;

    // Output to screen
    fragColor = vec4(final, final, final, 1.0);
}