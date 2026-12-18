void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Pulsing effect
    float time = iTime * 0.5;
    float scale = 0.5 + sin(time) * 0.5;
    uv = uv * scale - 0.5 * scale;

    // Wormhole effect
    float dist = length(uv);
    float angle = atan(uv.y, uv.x);
    float r = dist * 0.5;
    float theta = angle + r * 0.1;
    float x = r * cos(theta);
    float y = r * sin(theta);
    uv = vec2(x, y) + 0.5 * scale;

    // Color mapping
    col = vec3(0.5 + 0.5 * sin(time + uv.x * 10.0), 0.5 + 0.5 * cos(time + uv.y * 10.0), 0.5 + 0.5 * sin(time + uv.x * 10.0 + uv.y * 10.0));

    // Output to screen
    fragColor = vec4(col, 1.0);
}