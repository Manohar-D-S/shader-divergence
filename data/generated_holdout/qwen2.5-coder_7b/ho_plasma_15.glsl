void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Plasma effect parameters
    float time = iTime * 0.5;
    float scale = 10.0;
    float speed = 0.1;

    // Compute plasma effect
    float x = uv.x * scale + time * speed;
    float y = uv.y * scale + time * speed * 0.5;
    float a = sin(x) * cos(y) * 10.0;
    float b = cos(x) * sin(y) * 10.0;
    float c = sin(x + y) * 10.0;

    // Combine the effects
    col.r = sin(a) * 0.5 + 0.5;
    col.g = cos(b) * 0.5 + 0.5;
    col.b = sin(c) * 0.5 + 0.5;

    // Dim the color
    col *= 0.2;

    // Output to screen
    fragColor = vec4(col, 1.0);
}