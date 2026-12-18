void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based noise scale
    float t = iTime * 0.1;

    // FBM parameters
    float lacunarity = 2.0;
    float gain = 0.5;
    float octaves = 6.0;

    // FBM function
    float fbm(vec2 p)
    {
        float f = 0.0;
        float amp = 1.0;
        for (int i = 0; i < int(octaves); i++) {
            f += amp * abs(sin(p.xyx + vec3(0.0, t, t*0.1)));
            p *= lacunarity;
            amp *= gain;
        }
        return f;
    }

    // Cloud layer generation
    vec2 p = vec2(uv.x * 10.0, uv.y * 10.0);
    float cloud = fbm(p);
    cloud = pow(cloud, 2.0); // Soften the FBM output

    // Color the cloud
    vec3 col = vec3(cloud, cloud, cloud);

    // Output the final color
    fragColor = vec4(col, 1.0);
}