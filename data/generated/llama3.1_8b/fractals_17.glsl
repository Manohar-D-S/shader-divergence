void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Parameters
    float cx = 0.8 + sin(t) * 0.2;
    float cy = 0.2 + cos(t) * 0.2;
    float c = 2.0;

    // Julia set
    float x = 2.0 * uv.x - 1.0;
    float y = 2.0 * uv.y - 1.0;
    float z = x + y * iTime;
    float r = 0.0;
    for (int i = 0; i < 64; i++) {
        float z2 = z * z;
        float z4 = z2 * z2;
        if (z2 > c) {
            r = 1.0 - float(i) / 64.0;
            break;
        }
        z = z2 - z4 + x + y * iTime;
    }

    // Color
    vec3 col = vec3(0.0);
    if (r > 0.0) {
        col = vec3(r, r, r);
    } else {
        col = vec3(0.1, 0.1, 0.1);
    }

    // Output
    fragColor = vec4(col, 1.0);
}