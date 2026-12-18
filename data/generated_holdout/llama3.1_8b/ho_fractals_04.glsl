void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Zooming parameters
    float zoom = 1.0 + sin(iTime * 0.1) * 0.1;

    // Mandelbrot parameters
    vec2 c = uv * 2.0 - 1.0;
    c.x *= zoom;
    c.y *= zoom;

    // Maximum number of iterations
    const int maxIter = 256;

    // Iterate over the Mandelbrot set
    int iter = 0;
    float r2 = dot(c, c);
    while (r2 < 4.0 && iter < maxIter) {
        float r = sqrt(r2);
        c.x = c.x * r * r - c.y * r2;
        c.y = c.y * r2 + c.x * r;
        r2 = dot(c, c);
        iter++;
    }

    // Color the pixel based on the number of iterations
    float col = float(iter) / float(maxIter);
    vec3 colVec = vec3(0.0);
    if (iter == maxIter) {
        colVec = vec3(0.0, 0.0, 0.0); // Black
    } else {
        colVec = vec3(1.0 - col, col, 0.0); // Gradient color
    }

    // Output the final color
    fragColor = vec4(colVec, 1.0);
}