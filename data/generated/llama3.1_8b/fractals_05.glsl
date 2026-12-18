void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime;

    // Parameters for the Julia set
    vec2 c = vec2(0.5, 0.5); // Center of the Julia set
    float s = 1.5; // Scale of the Julia set

    // Calculate the complex number
    vec2 z = vec2(uv.x - 0.5, uv.y - 0.5) * s + c;

    // Julia set formula
    float iter = 0.0;
    float maxIter = 256.0;
    for (int i = 0; i < int(maxIter); i++) {
        float zr = z.x * z.x - z.y * z.y + c.x;
        float zi = 2.0 * z.x * z.y + c.y;
        z = vec2(zr, zi);
        if (z.x * z.x + z.y * z.y > 4.0) {
            break;
        }
        iter += 1.0;
    }

    // Color the pixel based on the number of iterations
    float col = float(iter) / maxIter;
    vec3 colVec = vec3(col, col, col);

    // Output the final color
    fragColor = vec4(colVec, 1.0);
}