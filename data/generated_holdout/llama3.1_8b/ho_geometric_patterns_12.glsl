void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime;
    vec2 res = iResolution.xy;

    // Tiling and rotation
    vec2 tileUV = floor(uv * 10.0) + 0.5;
    float angle = sin(time * 0.1) * 3.14;
    tileUV = rotate(tileUV, angle);

    // Geometric motif
    vec2 motif = tileUV;
    motif.x = abs(motif.x - 0.5) * 2.0;
    motif.y = abs(motif.y - 0.5) * 2.0;

    // Color
    vec3 col = vec3(0.0);
    col += step(motif.x, 1.0) * step(motif.y, 1.0) * 0.1;
    col += step(motif.x, 0.0) * step(motif.y, 0.0) * 0.1;
    col += step(motif.x, 1.0) * step(motif.y, 0.0) * 0.2;
    col += step(motif.x, 0.0) * step(motif.y, 1.0) * 0.2;

    // Output
    fragColor = vec4(col, 1.0);
}