void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Film grain
    float grain = sin((uv.x + t) * 100.0) * 0.1;
    grain += sin((uv.y + t) * 100.0) * 0.1;
    grain *= 0.5 + sin(t * 10.0) * 0.5;

    // Chromatic aberration
    float ca = sin((uv.x + t) * 10.0) * 0.1;
    ca += sin((uv.y + t) * 10.0) * 0.1;
    ca *= 0.5 + sin(t * 10.0) * 0.5;

    // Color
    vec3 col = vec3(sin(t * 10.0), cos(t * 10.0), sin(t * 10.0));

    // Apply grain and chromatic aberration
    col += grain * vec3(0.5, 0.3, 0.1);
    col += ca * vec3(0.1, 0.2, 0.3);

    // Output
    fragColor = vec4(col, 1.0);
}