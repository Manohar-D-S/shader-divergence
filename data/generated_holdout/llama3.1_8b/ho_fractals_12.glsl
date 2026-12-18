void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord/iResolution.xy;
    float t = iTime * 0.1; // adjust this value to change the zoom speed

    vec2 c = uv * 2.0 - 1.0; // map uv to [-1, 1] range
    c.x *= 1.5; // adjust this value to change the zoom direction

    float maxIter = 256.0;
    float iter = 0.0;
    float zr = 0.0;
    float zi = 0.0;

    for (int i = 0; i < int(maxIter); i++) {
        float temp = zr * zr - zi * zi + c.x;
        zi = 2.0 * zr * zi + c.y;
        zr = temp;
        if (zr * zr + zi * zi > 4.0) break;
        iter += 1.0;
    }

    float col = 0.0;
    if (iter < maxIter) {
        col = 1.0 - float(iter) / maxIter;
    }

    vec3 col3 = vec3(col, col, col);
    fragColor = vec4(col3, 1.0);
}