void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset
    float t = iTime * 0.1;

    // Interference pattern
    float i = sin((uv.x*10.0 + t)*3.14) * sin((uv.y*10.0 + t)*3.14);

    // Plasma colors
    vec3 c1 = vec3(1.0, 0.0, 0.0); // Red
    vec3 c2 = vec3(0.0, 1.0, 0.0); // Green
    vec3 c3 = vec3(0.0, 0.0, 1.0); // Blue

    // Interference pattern with colors
    vec3 col = mix(c1, c2, i) + mix(c2, c3, i);

    // Brightness and saturation
    col *= 1.0 + sin(i*3.14) * 0.5;

    // Output
    fragColor = vec4(col, 1.0);
}