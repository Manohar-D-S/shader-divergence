void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // HDR gradient
    vec3 col = vec3(uv.x, uv.y, 0.0);

    // Filmic tonemapping
    float exposure = 1.0;
    float contrast = 1.0;
    float gamma = 2.2;
    float whitePoint = 1.0;
    float blackPoint = 0.0;

    col = col * exposure;
    col = col * (1.0 + (col - 1.0) * contrast);
    col = pow(col, 1.0 / gamma);

    // Clamp to 0-1 range
    col = clamp(col, 0.0, 1.0);

    // Output HDR color
    fragColor = vec4(col, 1.0);
}