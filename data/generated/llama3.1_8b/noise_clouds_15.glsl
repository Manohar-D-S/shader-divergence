void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime;

    // Frequency and amplitude of the noise
    float freq = 10.0;
    float amp = 0.5;

    // Domain-warped noise
    float noise = 0.0;
    for (int i = 0; i < 10; i++) {
        float x = uv.x + (uv.y + i * 0.1) * sin(time + i * 0.1);
        float y = uv.y + (uv.x + i * 0.1) * sin(time + i * 0.1);
        noise += sin(x * freq + y * freq) * amp;
        amp *= 0.9;
    }

    // Color
    vec3 col = vec3(noise);

    // Output
    fragColor = vec4(col, 1.0);
}