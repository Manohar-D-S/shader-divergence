void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Seed for the Voronoi pattern
    vec2 seed = vec2(sin(iTime), cos(iTime));

    // Calculate the Voronoi cell boundaries
    vec2 p = floor(uv * 10.0);
    vec2 q = p + vec2(1.0, 0.0);
    vec2 r = p + vec2(0.0, 1.0);
    vec2 s = q + vec2(1.0, 0.0);
    vec2 t = r + vec2(0.0, 1.0);

    // Calculate the distances to the Voronoi cell boundaries
    float d = distance(uv, p);
    float e = distance(uv, q);
    float f = distance(uv, r);
    float g = distance(uv, s);
    float h = distance(uv, t);

    // Select the closest cell boundary
    float minD = min(d, min(e, min(f, min(g, h))));

    // Calculate the color based on the distance to the closest cell boundary
    vec3 col = vec3(0.0);
    if (minD < 0.1) {
        col = vec3(1.0, 1.0, 1.0);
    } else if (minD < 0.2) {
        col = vec3(0.5, 0.5, 0.5);
    } else if (minD < 0.3) {
        col = vec3(0.0, 0.0, 1.0);
    } else {
        col = vec3(1.0, 0.0, 0.0);
    }

    // Output the final color
    fragColor = vec4(col, 1.0);
}