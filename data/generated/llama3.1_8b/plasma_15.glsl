void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float time = iTime * 0.1;

    // Plasma frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Plasma calculation
    float plasma = sin((uv.x + time) * freq) * amp;
    plasma += sin((uv.y + time) * freq) * amp;
    plasma += sin((uv.x + uv.y + time) * freq) * amp;

    // Color calculation
    vec3 col = vec3(plasma);
    col = mix(vec3(0.0), col, smoothstep(0.0, 0.5, plasma));

    // Output the final color
    fragColor = vec4(col, 1.0);
}