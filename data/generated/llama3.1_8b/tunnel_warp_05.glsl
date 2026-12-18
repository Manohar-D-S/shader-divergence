void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Calculate the distance from the center of the screen
    float d = length(uv - 0.5);

    // Calculate the frequency and amplitude of the warp
    float freq = 10.0 + sin(t * 0.1);
    float amp = 0.1 + sin(t * 0.2);

    // Calculate the warp factor
    float warp = sin(freq * d * 3.14) * amp;

    // Calculate the final color
    vec3 col = vec3(
        sin(warp + t * 0.5),
        sin(warp + t * 0.7),
        sin(warp + t * 0.9)
    );

    // Output the final color
    fragColor = vec4(col, 1.0);
}