void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Seed points
    vec2 seed[256];
    for (int i = 0; i < 256; i++) {
        seed[i] = vec2(sin(i*0.1 + iTime), cos(i*0.1 + iTime));
    }

    // Calculate distance to seed points
    float dist = 1e30;
    for (int i = 0; i < 256; i++) {
        float d = distance(uv, seed[i]);
        dist = min(dist, d);
    }

    // Color based on distance
    vec3 col = vec3(dist);

    // Add some noise to the color
    col += sin(dist * 10.0 + iTime) * 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}