// Burning Ship Fractal Shader
// By Qwen, created by Alibaba Cloud

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Resolution and time
    vec2 iResolution = vec2(800.0, 600.0);
    float iTime = 0.0; // This should be updated in your application

    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and center the coordinates
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based parameters
    float time = iTime * 0.5;

    // Burning Ship fractal parameters
    vec2 z = vec2(0.0);
    vec2 c = uv;
    float iterations = 0.0;
    float maxIterations = 100.0;

    // Main loop
    for (float i = 0.0; i < maxIterations; i++)
    {
        // Burning Ship formula
        z.x = abs(z.x) * z.x - z.y * z.y + c.x;
        z.y = 2.0 * abs(z.x) * z.y + c.y;

        // Distance estimation
        float d = length(z);

        // Escape condition
        if (d > 4.0)
        {
            break;
        }

        // Increment iterations
        iterations = i;
    }

    // Color mapping
    float color = iterations / maxIterations;
    color = smoothstep(0.0, 1.0, color);
    color = pow(color, 1.0 + sin(time) * 0.5);

    // Final color
    fragColor = vec4(vec3(color), 1.0);
}