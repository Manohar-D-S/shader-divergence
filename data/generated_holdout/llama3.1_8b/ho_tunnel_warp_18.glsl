void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Polar coordinates
    float r = length(uv);
    float theta = atan(uv.y, uv.x);

    // Rotate theta by time
    theta += iTime;

    // Map theta to a value between 0 and 1
    theta = fract(theta);

    // Map r to a value between 0 and 1
    r = fract(r);

    // Color based on polar coordinates
    vec3 col = vec3(r, sin(theta * 10.0), cos(theta * 10.0));

    // Output to screen
    fragColor = vec4(col, 1.0);
}