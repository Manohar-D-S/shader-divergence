void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based animation
    float t = iTime * 0.5;

    // Create an HDR gradient
    vec3 hdrGradient = vec3(uv.x, uv.y, 1.0) + vec3(0.5, 0.0, 0.0) * sin(t);

    // Filmic tonemapping
    vec3 filmic = hdrGradient * (1.0 + hdrGradient * 0.25) / (1.0 + hdrGradient);
    filmic = pow(filmic, vec3(1.0 / 2.2));

    // Output the result
    fragColor = vec4(filmic, 1.0);
}