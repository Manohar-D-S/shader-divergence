void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based noise frequency
    float t = iTime * 0.1;

    // Layer 1: Soft cloud noise
    float cloud1 = smoothstep(0.5, 0.7, sin((uv.x + t) * 10.0));
    cloud1 = mix(cloud1, 1.0 - cloud1, 0.5);

    // Layer 2: Soft cloud noise with different frequency
    float cloud2 = smoothstep(0.3, 0.5, sin((uv.x + t * 2.0) * 20.0));
    cloud2 = mix(cloud2, 1.0 - cloud2, 0.5);

    // Layer 3: Soft cloud noise with different frequency and offset
    float cloud3 = smoothstep(0.2, 0.4, sin((uv.x + t * 3.0 + 0.1) * 30.0));
    cloud3 = mix(cloud3, 1.0 - cloud3, 0.5);

    // Combine the layers
    float cloud = cloud1 + cloud2 + cloud3;

    // Output the final color
    fragColor = vec4(cloud, 1.0);
}