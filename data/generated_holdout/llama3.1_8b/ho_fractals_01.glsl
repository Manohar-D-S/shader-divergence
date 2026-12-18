void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 c = vec2(0.0, 0.0); // center of the fractal
    vec2 z = vec2(uv.x, uv.y); // initial value for the iteration
    float maxIter = 256.0; // maximum number of iterations
    float i = 0.0; // current iteration

    // evolve the fractal over time
    c.x = sin(iTime * 0.1) * 0.5 + 0.5;
    c.y = sin(iTime * 0.2) * 0.5 + 0.5;

    // iterate over the complex plane
    for (i = 0.0; i < maxIter; i++) {
        z.x = z.x * z.x - z.y * z.y + c.x;
        z.y = 2.0 * z.x * z.y + c.y;

        // check for divergence
        if (z.x * z.x + z.y * z.y > 4.0) {
            break;
        }
    }

    // color the pixel based on the number of iterations
    float col = float(i) / maxIter;
    vec3 colVec = vec3(col, col, col);

    fragColor = vec4(colVec, 1.0);
}