void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Zooming parameters
    float zoom = 1.0 + sin(iTime * 0.1) * 0.1;
    float offset = sin(iTime * 0.05) * 0.1;

    // Mandelbrot parameters
    vec2 c = vec2(uv.x * 3.5 - 2.5 + offset, uv.y * 2.0 - 1.0 + offset) / zoom;
    vec2 z = vec2(0.0, 0.0);

    // Maximum number of iterations
    int maxIter = 256;

    // Iterate
    for (int i = 0; i < maxIter; i++) {
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y) + c;
        if (dot(z, z) > 4.0) {
            break;
        }
    }

    // Color
    vec3 col = vec3(0.0);
    if (i < maxIter) {
        col = vec3(1.0 - float(i) / float(maxIter));
    } else {
        col = vec3(0.0);
    }

    // Output
    fragColor = vec4(col, 1.0);
}