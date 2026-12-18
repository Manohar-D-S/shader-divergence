void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based animation
    float t = iTime * 0.5;

    // Procedural gradient
    vec3 gradient = mix(vec3(0.2, 0.4, 0.6), vec3(0.8, 0.6, 0.4), uv.y);
    gradient = mix(gradient, vec3(0.1, 0.1, 0.1), uv.x);

    // Tone mapping
    gradient = gradient / (gradient + 1.0);

    // Vignette
    float vignette = smoothstep(0.8, 1.0, length(uv - 0.5));
    gradient *= vignette;

    // Output color
    fragColor = vec4(gradient, 1.0);
}