void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time is used to animate the fractal
    float t = iTime * 0.1;

    // Julia set parameters
    vec2 c = vec2(0.8, 0.2) + vec2(sin(t), cos(t)) * 0.1;

    // Calculate the number of iterations
    int i = 0;
    float zr = 0.0;
    float zi = 0.0;
    for (i = 0; i < 256; i++) {
        float zr2 = zr * zr - zi * zi + c.x;
        zi = 2.0 * zr * zi + c.y;
        zr = zr2;
        if (zr * zr + zi * zi > 4.0) break;
    }

    // Color the pixel based on the number of iterations
    vec3 col = vec3(0.0);
    if (i < 256) {
        col = vec3(float(i) / 255.0, 0.0, 1.0);
    } else {
        col = vec3(1.0, 1.0, 1.0);
    }

    // Output to screen
    fragColor = vec4(col,1.0);
}