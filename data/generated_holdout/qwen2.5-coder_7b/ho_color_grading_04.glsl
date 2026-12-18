void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Gradient color
    vec3 gradient = mix(vec3(0.2, 0.4, 0.6), vec3(0.8, 0.6, 0.4), uv.y);

    // Vignette
    float vignette = smoothstep(0.8, 1.0, length(uv - 0.5));

    // Tone mapping
    gradient = pow(gradient, vec3(1.0 / 2.2));

    // Combine gradient, vignette, and tone mapping
    vec3 finalColor = gradient * vignette;

    // Output final color
    fragColor = vec4(finalColor, 1.0);
}