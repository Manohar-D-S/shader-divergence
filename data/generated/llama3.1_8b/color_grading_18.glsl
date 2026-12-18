void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // HDR gradient
    vec3 col = vec3(uv.x, uv.y, 0.0);

    // Filmic tonemapping
    float exposure = 1.0;
    float gamma = 2.2;
    float contrast = 1.0;
    float white = 1.0;

    col = col * exposure;
    col = pow(col, vec3(1.0 / gamma));
    col = col * (1.0 + (col * (contrast - 1.0)));
    col = col / (col + white);

    // Output to screen
    fragColor = vec4(col, 1.0);
}