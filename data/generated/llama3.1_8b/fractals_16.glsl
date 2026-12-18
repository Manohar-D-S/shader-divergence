void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-dependent zoom factor
    float zoom = 1.0 + 0.5 * sin(iTime);

    // Calculate the Mandelbrot set
    vec2 c = (uv - 0.5) * zoom;
    float maxIter = 256.0;
    float iter = 0.0;
    float zr = 0.0;
    float zi = 0.0;
    for (int i = 0; i < maxIter; i++) {
        float zr2 = zr * zr;
        float zi2 = zi * zi;
        float zr4 = zr2 * zr2;
        float zi4 = zi2 * zi2;
        float zr6 = zr4 * zr2;
        float zi6 = zi4 * zi2;
        if (zr2 + zi2 > 4.0) break;
        zr = zr2 - zi2 + c.x;
        zi = 2.0 * zr * zi + c.y;
        iter = i;
    }

    // Color the Mandelbrot set
    vec3 col = vec3(0.0);
    if (iter < maxIter) {
        col = vec3(0.0, 0.0, 0.0); // Black
    } else {
        col = vec3(1.0, 0.0, 0.0); // Red
    }

    // Add some animation to the color
    col = mix(col, vec3(0.0, 1.0, 0.0), sin(iTime));

    // Output the final color
    fragColor = vec4(col, 1.0);
}