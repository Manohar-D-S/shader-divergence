void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Burning Ship parameters
    float a = 1.0;
    float b = 1.0;

    // Mandelbox iteration count
    int maxIter = 128;

    // Iterate over the Mandelbox
    int iter = 0;
    float x = uv.x;
    float y = uv.y;
    float x2 = x*x;
    float y2 = y*y;
    float x4 = x2*x2;
    float y4 = y2*y2;
    float x8 = x4*x4;
    float y8 = y4*y4;
    float x16 = x8*x8;
    float y16 = y8*y8;

    for (int i = 0; i < maxIter; i++) {
        float dx = x2 + y2 - a;
        float dy = x * y - b;
        float d2 = dx * dx + dy * dy;
        if (d2 > 4.0) break;
        x = dx;
        y = dy;
        x2 = x*x;
        y2 = y*y;
        x4 = x2*x2;
        y4 = y2*y2;
        x8 = x4*x4;
        y8 = y4*y4;
        x16 = x8*x8;
        y16 = y8*y8;
    }

    // Color based on iteration count
    float c = float(iter) / float(maxIter);
    vec3 col = vec3(c, c, c);

    // Add some noise to the color
    col += sin(c * 10.0) * 0.1;

    fragColor = vec4(col, 1.0);
}