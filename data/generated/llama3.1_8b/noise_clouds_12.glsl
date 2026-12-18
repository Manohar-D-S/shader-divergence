void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float time = iTime * 0.1; // adjust this value to control animation speed

    // Fractal noise function ( Simplex noise implementation )
    float noise(vec2 p) {
        p = fract(p * 0.31831 + 0.0);
        p *= 3.0 + sin(6.2831 * p.x);
        p = fract(p * 0.31831 + 0.0);
        return p.x;
    }

    // Cloud generation
    float cloud = 0.0;
    for (int i = 0; i < 10; i++) {
        vec2 p = vec2(uv.x + sin(time + i * 0.1), uv.y + cos(time + i * 0.1));
        cloud += noise(p) * 0.1;
    }

    // Color calculation
    vec3 col = vec3(cloud, cloud, cloud);
    col = mix(col, vec3(1.0), cloud); // fade out clouds at edges

    // Output
    fragColor = vec4(col, 1.0);
}