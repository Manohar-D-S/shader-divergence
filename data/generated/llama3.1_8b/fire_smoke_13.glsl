void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime * 0.1; // adjust this value to control speed
    vec2 res = iResolution.xy;

    // Smoke density
    float smokeDensity = 0.0;
    for (int i = 0; i < 10; i++) {
        float dist = length(uv - vec2(0.5, 0.5 + sin(time + i * 0.1) * 0.1));
        smokeDensity += exp(-dist * dist * 10.0);
    }

    // Color
    vec3 col = vec3(0.0);
    col += vec3(1.0, 0.5, 0.2) * smokeDensity * 0.5; // base color

    // Animation
    col += vec3(0.5, 1.0, 0.5) * sin(time + uv.x * 10.0) * 0.2; // wavy motion
    col += vec3(0.2, 0.5, 1.0) * sin(time + uv.y * 10.0) * 0.2; // vertical motion

    // Output
    fragColor = vec4(col, 1.0);
}