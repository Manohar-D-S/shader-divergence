void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Scale to [-1, 1]

    // Time-based rotation and scaling
    float angle = iTime * 0.5;
    mat2 rot = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    uv = rot * uv;
    uv *= 1.0 + sin(iTime * 0.3) * 0.5;

    // IFS fractal parameters
    int iterations = 100;
    float scale = 0.5;
    vec2 pos = vec2(0.0);
    float minDist = 1000.0;

    for (int i = 0; i < iterations; i++)
    {
        // Apply random transformations
        float r = fract(sin(mod(dot(uv, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);
        float a = r * 6.283185307179586;
        float s = scale * pow(0.5, float(i));

        // Transform the point
        vec2 p = uv * s;
        p = rot * p;
        p += pos;

        // Update the minimum distance
        minDist = min(minDist, length(p));

        // Update the position for the next iteration
        pos = p;
    }

    // Color based on the minimum distance
    float color = 1.0 - smoothstep(0.0, 0.01, minDist);
    fragColor = vec4(vec3(color), 1.0);
}