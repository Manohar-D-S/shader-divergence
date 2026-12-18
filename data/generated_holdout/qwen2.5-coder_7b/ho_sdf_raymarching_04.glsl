// Shadertoy Raymarched Sphere on Floor
// by Your Name

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Camera parameters
    vec3 cameraPos = vec3(0.0, 0.0, 5.0);
    vec3 cameraDir = normalize(vec3(uv * 2.0 - 1.0, -1.0));

    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.01;
    float stepSize = 0.01;

    // Raymarch loop
    float dist = 0.0;
    vec3 pos = cameraPos;
    for (int i = 0; i < 256; i++)
    {
        dist = sphere(pos);
        if (dist < minDist)
        {
            break;
        }
        pos += cameraDir * dist;
        if (length(pos) > maxDist)
        {
            break;
        }
    }

    // Calculate color
    vec3 color = vec3(0.0);
    if (dist < minDist)
    {
        // Sphere hit
        vec3 normal = normalize(pos);
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(normal, lightDir), 0.0);
        color = vec3(1.0, 0.5, 0.5) * diffuse;
    }
    else
    {
        // Background
        color = vec3(0.2, 0.3, 0.4);
    }

    // Output color
    fragColor = vec4(color, 1.0);
}

// Sphere function
float sphere(vec3 p)
{
    return length(p) - 1.0;
}