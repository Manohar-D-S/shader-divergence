void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based gradient
    float t = iTime * 0.5;
    vec3 gradient = mix(vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), uv.x);
    gradient = mix(gradient, vec3(0.0, 1.0, 0.0), uv.y);

    // HDR to LDR conversion with filmic tonemapping
    vec3 hdrColor = gradient;
    vec3 filmic = hdrColor * (1.0 + hdrColor * 0.5) / (1.0 + hdrColor);
    filmic = pow(filmic, vec3(1.0 / 2.2));

    // Output the final color
    fragColor = vec4(filmic, 1.0);
}