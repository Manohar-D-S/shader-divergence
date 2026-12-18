void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    float t = iTime * 0.1; // animation speed

    float cx = uv.x * 2.0 - 1.0;
    float cy = uv.y * 2.0 - 1.0;

    float r2 = cx * cx + cy * cy;
    float zr2 = r2;
    float zi2 = 0.0;

    int iter = 0;
    for (int i = 0; i < 256; i++) {
        float zr = zr2 - zi2;
        float zi = 2.0 * zr2 * zi2;
        r2 = zr * zr + zi * zi;
        zr2 = r2;
        zi2 = zi;
        if (r2 > 4.0) break;
        iter++;
    }

    // zooming effect
    float zoom = 1.0 + sin(t * 0.1) * 0.1;
    cx *= zoom;
    cy *= zoom;

    // color
    vec3 col = vec3(0.0);
    if (r2 > 4.0) {
        col = vec3(1.0, 0.0, 0.0); // red for outside
    } else {
        col = vec3(0.0, 0.0, 1.0); // blue for inside
    }

    fragColor = vec4(col, 1.0);
}