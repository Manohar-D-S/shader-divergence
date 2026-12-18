void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Sine wave plasma effect
    float time = iTime * 0.5;
    float scale = 10.0;
    float freq = 10.0;

    // Calculate the sine wave for each color channel
    col.r = sin(uv.x * scale + time + freq * 0.0) * 0.5 + 0.5;
    col.g = sin(uv.y * scale + time + freq * 0.2) * 0.5 + 0.5;
    col.b = sin(uv.x * scale + uv.y * scale + time + freq * 0.4) * 0.5 + 0.5;

    // Slightly desaturate the color
    float desat = 0.2;
    col = mix(col, vec3(dot(col, vec3(0.299, 0.587, 0.114))), desat);

    // Output to screen
    fragColor = vec4(col, 1.0);
}