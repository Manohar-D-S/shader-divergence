void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float t = iTime;
    vec2 res = iResolution.xy;

    // Convert to polar coordinates
    float r = length(uv);
    float theta = atan(uv.y, uv.x);

    // Rotate polar coordinates over time
    theta += t * 0.1;

    // Map polar coordinates to screen coordinates
    vec2 pos = vec2(r * cos(theta), r * sin(theta));

    // Scale and translate to create tunnel effect
    pos *= 2.0;
    pos += vec2(0.5, 0.5);

    // Map to screen coordinates
    vec2 screenPos = pos * res / 2.0;

    // Color based on distance from center
    float dist = length(screenPos - res / 2.0);
    float col = smoothstep(0.0, 0.5, dist);

    // Output color
    fragColor = vec4(vec3(col), 1.0);
}