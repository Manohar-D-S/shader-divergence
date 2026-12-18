void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based frequency and amplitude for the noise
    float t = iTime * 0.1;
    float freq = 10.0 + sin(t * 0.1) * 5.0;
    float amp = 0.5 + sin(t * 0.01) * 0.2;

    // Domain-warped noise function
    float noise = 0.0;
    for (int i = -3; i <= 3; i++)
    {
        float x = uv.x + i * freq;
        float y = uv.y + i * freq;
        noise += sin(x * 12.9898 + y * 78.233) * 0.5;
    }
    noise = (noise + 1.0) * 0.5;

    // Apply domain warping
    float warp = sin(uv.x * 12.9898 + uv.y * 78.233 + t * 0.1);
    noise = noise * (1.0 + warp * 0.5);

    // Output the final color
    fragColor = vec4(vec3(noise), 1.0);
}