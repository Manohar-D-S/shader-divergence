void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time variable
    float time = iTime * 0.1;

    // Julia set parameters
    vec2 c = vec2(0.8, 0.2) + vec2(sin(time), cos(time)) * 0.1;
    float maxIter = 256.0;

    // Mandelbrot-like iteration
    float zr = 0.0;
    float zi = 0.0;
    float r2 = 0.0;
    float iter = 0.0;

    for (int i = 0; i < int(maxIter); i++) {
        r2 = zr*zr + zi*zi;
        if (r2 > 4.0) break;
        zr = zr*zr - zi*zi + c.x;
        zi = 2.0*zr*zi + c.y;
    }

    // Color based on iteration count
    float col = float(iter) / maxIter;
    vec3 colVec = vec3(col, col, col);

    // Output the final color
    fragColor = vec4(colVec, 1.0);
}