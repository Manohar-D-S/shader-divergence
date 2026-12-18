void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for animation
    float t = iTime * 0.1;

    // Layer 1: Simple noise
    float noise1 = sin((uv.x + t) * 12.0) * sin((uv.y + t) * 13.0);

    // Layer 2: Softened noise with Gaussian blur
    float noise2 = texture2D( iChannel0, vec2(uv.x + t * 0.1, uv.y + t * 0.1) ).r;
    noise2 = noise2 * 0.5 + 0.5;
    noise2 = noise2 * noise2 * (1.0 - noise2);

    // Layer 3: Softened noise with Gaussian blur and offset
    float noise3 = texture2D( iChannel0, vec2(uv.x + t * 0.2, uv.y + t * 0.2) ).r;
    noise3 = noise3 * 0.5 + 0.5;
    noise3 = noise3 * noise3 * (1.0 - noise3);

    // Combine layers with different strengths and offsets
    float cloud = (noise1 * 0.5 + noise2 * 0.3 + noise3 * 0.2) * 0.5 + 0.5;

    // Output final color
    fragColor = vec4(cloud, cloud, cloud, 1.0);
}