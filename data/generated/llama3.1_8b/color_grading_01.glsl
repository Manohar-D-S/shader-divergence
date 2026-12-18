void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Chromatic aberration
    float ca = sin(iTime*0.1);
    vec3 caCol = vec3(
        texture2D(iChannel0, uv + vec2(ca, 0.0)).r,
        texture2D(iChannel0, uv + vec2(0.0, ca)).g,
        texture2D(iChannel0, uv + vec2(-ca, 0.0)).b
    );

    // Film grain
    float grain = sin(iTime*0.01);
    col += caCol * (1.0 + grain * 0.1);

    // Output
    fragColor = vec4(col, 1.0);
}