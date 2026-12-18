void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-dependent gradient
    float t = iTime * 0.1;
    float gradient = sin(t + uv.x * 10.0) * 0.5 + 0.5;

    // Vignette
    float vignette = 1.0 - length(uv - 0.5) * 2.0;
    vignette = smoothstep(0.0, 0.1, vignette);

    // Tone mapping
    float toneMapped = pow(gradient * vignette, 1.0/2.2);

    // Output
    fragColor = vec4(toneMapped, toneMapped, toneMapped, 1.0);
}