void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float t = iTime * 0.1;

    // Calculate wave frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Calculate wave height
    float waveHeight = sin((uv.x + t) * freq) * amp;

    // Calculate wave color
    vec3 col = vec3(waveHeight);

    // Output to screen
    fragColor = vec4(col,1.0);
}