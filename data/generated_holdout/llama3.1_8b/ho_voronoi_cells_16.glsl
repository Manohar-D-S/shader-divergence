void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Seed values for the Voronoi cells
    vec2 seed = vec2(sin(iTime*0.1), cos(iTime*0.1));

    // Calculate the distance to the nearest seed point
    float d = length(uv - seed);

    // Color the cells based on their distance to the seed
    vec3 col = vec3(0.0);
    if (d < 0.1) col = vec3(1.0, 0.0, 0.0); // red for the closest cell
    else if (d < 0.2) col = vec3(1.0, 1.0, 0.0); // yellow for the next closest cell
    else if (d < 0.3) col = vec3(0.0, 1.0, 0.0); // green for the next cell
    else col = vec3(0.0, 0.0, 1.0); // blue for the farthest cell

    // Add some noise to the color to create a more interesting pattern
    col += sin((uv + seed) * 10.0) * 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}