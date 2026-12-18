void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Seed value for the noise function
    float seed = iTime * 0.1;

    // Calculate the Voronoi cell coordinates
    vec2 cellCoord = floor(uv * 10.0) + seed;

    // Calculate the distance to the nearest cell boundary
    float dist = length(uv - cellCoord);

    // Color the cell based on its distance from the current pixel
    vec3 col = vec3(dist * 0.1, 0.0, 0.0);

    // Add some noise to the color
    col += sin((cellCoord + seed) * 12.0) * 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}