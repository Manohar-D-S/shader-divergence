void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // HDR gradient values
    float gradient = uv.x + uv.y;

    // Filmic tone mapping (Reinhard's tone mapping)
    float exposure = 1.0;
    float white = 1.0;
    float tonemap = 1.0 / (gradient * gradient + 1.0);
    tonemap = tonemap * tonemap;
    tonemap = tonemap * white;
    tonemap = tonemap * exposure;

    // Output the tonemapped gradient value
    fragColor = vec4(tonemap, tonemap, tonemap, 1.0);
}