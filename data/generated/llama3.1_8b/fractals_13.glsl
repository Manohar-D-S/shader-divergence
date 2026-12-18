void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime;

    // Parameters
    float cx = 0.0;
    float cy = 0.0;
    float c = 1.0;
    float maxIter = 256.0;

    // Calculate the complex number
    float x = 2.0 * uv.x - 1.0;
    float y = 2.0 * uv.y - 1.0;
    float zx = x;
    float zy = y;

    // Iterate
    for (int i = 0; i < int(maxIter); i++) {
        float temp = zx * zx - zy * zy + cx;
        zy = 2.0 * zx * zy + cy;
        zx = temp;
        if (zx * zx + zy * zy > c) {
            // Color based on iteration count
            float r = float(i) / maxIter;
            float g = 0.0;
            float b = 0.0;
            fragColor = vec4(r, g, b, 1.0);
            return;
        }
    }

    // Color based on escape time
    float r = 0.0;
    float g = 0.0;
    float b = 0.0;
    fragColor = vec4(r, g, b, 1.0);
}