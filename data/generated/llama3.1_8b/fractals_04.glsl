void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Zooming parameters
    float zoom = 1.0 + sin(iTime * 0.1) * 0.1;
    vec2 center = vec2(0.5, 0.5) + sin(iTime * 0.2) * 0.1;

    // Mandelbrot parameters
    float maxIter = 256.0;
    float bailout = 4.0;

    // Calculate coordinates
    vec2 c = (uv - center) * zoom;
    float zr = c.x;
    float zi = c.y;

    // Iterate Mandelbrot
    float iter = 0.0;
    for (int i = 0; i < int(maxIter); i++) {
        float zr2 = zr * zr;
        float zi2 = zi * zi;
        if (zr2 + zi2 > bailout) {
            break;
        }
        float nzr = zr2 - zi2 + c.x;
        float nzi = 2.0 * zr * zi + c.y;
        zr = nzr;
        zi = nzi;
        iter = float(i);
    }

    // Color
    vec3 col = vec3(0.0);
    if (iter < maxIter) {
        col = vec3(0.0, 0.0, 0.0);
    } else {
        col = vec3(1.0, 0.0, 0.0);
    }

    // Output
    fragColor = vec4(col, 1.0);
}