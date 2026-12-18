void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-dependent parameters
    float t = iTime * 0.1;
    float a = sin(t) * 2.0;
    float b = cos(t) * 2.0;

    // Julia set parameters
    float c = 0.5 + 0.5 * sin(t);
    float d = 0.5 + 0.5 * cos(t);

    // Calculate the complex number
    float x = 2.0 * (uv.x - 0.5);
    float y = 2.0 * (uv.y - 0.5);
    float z = x + y * i;
    float c2 = c + d * i;

    // Iterate the Julia set formula
    int i = 0;
    for (i = 0; i < 256; i++) {
        float z2 = z * z;
        float z3 = z2 * z;
        float z4 = z3 * z;
        float c2r = c2 * c2;
        float c2i = c2r * c2;
        if (z2 + c2r > 4.0 || z3 + c2i > 4.0) {
            break;
        }
        z = z2 + c2 + z3 + c2i;
    }

    // Color the pixel based on the iteration count
    float col = float(i) / 256.0;
    vec3 colVec = vec3(col, col, col);
    fragColor = vec4(colVec, 1.0);
}