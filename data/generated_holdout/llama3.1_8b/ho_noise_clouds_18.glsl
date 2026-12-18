void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Clouds
    float cloud = 0.0;
    for (int i = 0; i < 10; i++) {
        float freq = 0.1 + i * 0.1;
        cloud += sin((uv.x + t * freq) * 10.0) * 0.1;
    }

    // Add some noise
    cloud += sin((uv.y + t * 0.1) * 10.0) * 0.1;

    // Color
    vec3 col = vec3(cloud);

    // Output
    fragColor = vec4(col,1.0);
}