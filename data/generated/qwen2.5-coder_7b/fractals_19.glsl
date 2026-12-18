// IFS Fractal Shader by Qwen

// Main image function as required by Shadertoy
void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // iResolution and iTime are predefined inputs in Shadertoy
    vec2 iResolution = iResolution.xy;
    float iTime = iTime;

    // Normalize pixel coordinates to [-1, 1]
    vec2 uv = (fragCoord.xy / iResolution.xy) * 2.0 - 1.0;

    // Scale and rotate the UV coordinates
    uv = rotate(uv, iTime * 0.5);
    uv = scale(uv, 0.5);

    // Apply IFS transformations
    vec2 p = uv;
    for (int i = 0; i < 10; i++)
    {
        p = transform(p);
        p = rotate(p, iTime * 0.5);
        p = scale(p, 0.5);
    }

    // Distance to the fractal boundary
    float d = length(p);

    // Color based on distance
    vec3 col = vec3(0.0);
    if (d < 0.01)
    {
        col = vec3(1.0, 0.0, 0.0);
    }
    else if (d < 0.02)
    {
        col = vec3(0.0, 1.0, 0.0);
    }
    else if (d < 0.03)
    {
        col = vec3(0.0, 0.0, 1.0);
    }

    // Output the final color
    fragColor = vec4(col, 1.0);
}

// Helper functions
vec2 rotate(vec2 v, float a)
{
    float s = sin(a);
    float c = cos(a);
    return mat2(c, -s, s, c) * v;
}

vec2 scale(vec2 v, float s)
{
    return v * s;
}

vec2 transform(vec2 p)
{
    // Example IFS transformation
    vec2 p1 = rotate(p, 0.2) * 0.5 + vec2(0.5, 0.0);
    vec2 p2 = rotate(p, -0.2) * 0.5 + vec2(-0.5, 0.0);
    vec2 p3 = rotate(p, 0.4) * 0.5 + vec2(0.0, 0.5);
    vec2 p4 = rotate(p, -0.4) * 0.5 + vec2(0.0, -0.5);

    // Choose a random transformation
    float r = fract(iTime * 10.0);
    if (r < 0.25)
    {
        return p1;
    }
    else if (r < 0.5)
    {
        return p2;
    }
    else if (r < 0.75)
    {
        return p3;
    }
    else
    {
        return p4;
    }
}