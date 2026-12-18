void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset
    float t = iTime * 0.01;

    // Plasma frequency
    float f = 10.0;

    // Plasma amplitude
    float a = 0.5;

    // Plasma offset
    float o = 0.5;

    // Calculate plasma
    float p = sin((uv.x + t) * f) * sin((uv.y + t) * f) * a + o;

    // Color
    vec3 col = vec3(p);

    // Output
    fragColor = vec4(col,1.0);
}