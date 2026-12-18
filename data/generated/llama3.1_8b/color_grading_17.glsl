void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Chromatic Aberration
    vec2 chromaticAberration = vec2(
        sin((uv.x + iTime * 0.1) * 10.0) * 0.01,
        sin((uv.y + iTime * 0.1) * 10.0) * 0.01
    );
    uv += chromaticAberration;

    // Film Grain
    float grain = sin((uv.x + iTime * 0.1) * 10.0) * 0.1;
    grain += sin((uv.y + iTime * 0.1) * 10.0) * 0.1;
    grain = pow(grain, 2.0);
    col += grain * 0.1;

    // Color
    col += sin((uv.x + iTime * 0.1) * 10.0) * 0.5;
    col += sin((uv.y + iTime * 0.1) * 10.0) * 0.5;

    // Output
    fragColor = vec4(col, 1.0);
}