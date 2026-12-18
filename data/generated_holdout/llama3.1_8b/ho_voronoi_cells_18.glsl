void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Seed the random number generator with time
    float seed = iTime * 0.01;

    // Calculate the Voronoi cell coordinates
    vec2 cell = floor(uv * 10.0) + vec2(seed, seed * 0.1);

    // Calculate the distance to the nearest site
    float dist = length(uv - cell);

    // Calculate the color based on the distance and cell coordinates
    vec3 col = vec3(
        sin((cell.x + seed) * 0.1),
        sin((cell.y + seed * 0.1) * 0.1),
        sin((cell.x + cell.y + seed) * 0.1)
    );

    // Add some noise to the color
    col += sin((dist * 10.0 + seed) * 0.1);

    // Output the final color
    fragColor = vec4(col, 1.0);
}