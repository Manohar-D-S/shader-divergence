void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalize pixel coordinates to [0, 1]
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float t = iTime * 0.5;

    // Plasma effect parameters
    float scale = 100.0;
    float speed = 0.5;

    // Compute plasma effect
    vec3 plasma = vec3(0.0);
    plasma.r = sin(uv.x * scale + t * speed) * 0.5 + 0.5;
    plasma.g = sin(uv.y * scale + t * speed + 2.0) * 0.5 + 0.5;
    plasma.b = sin(uv.x * scale + uv.y * scale + t * speed + 3.0) * 0.5 + 0.5;

    // Neon effect
    plasma = pow(plasma, vec3(2.0));
    plasma = clamp(plasma, 0.0, 1.0);

    // Color grading
    vec3 color = vec3(0.0);
    color.r = plasma.r * 0.8 + plasma.g * 0.2;
    color.g = plasma.g * 0.8 + plasma.b * 0.2;
    color.b = plasma.b * 0.8 + plasma.r * 0.2;

    // Output the final color
    fragColor = vec4(color, 1.0);
}