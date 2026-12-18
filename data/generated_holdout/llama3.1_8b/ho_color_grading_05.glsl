void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1;

    // Film grain
    float grain = sin((uv.x + time) * 100.0) * 0.1;
    grain += sin((uv.y + time) * 100.0) * 0.1;
    grain = pow(grain, 2.0);

    // Chromatic aberration
    vec2 chromatic = vec2(sin((uv.x + time) * 10.0), sin((uv.y + time) * 10.0));
    chromatic *= 0.01;

    // Color
    vec3 col = vec3(sin((uv.x + time) * 10.0 + chromatic.x), sin((uv.y + time) * 10.0 + chromatic.y), sin((uv.x + time) * 10.0 + chromatic.x));

    // Output
    fragColor = vec4(col + grain, 1.0);
}