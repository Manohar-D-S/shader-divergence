void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Resolution
    vec2 iResolution = vec2(800.0, 600.0);
    
    // Time
    float iTime = 0.0; // This will be set by Shadertoy
    
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;
    
    // Camera position and direction
    vec3 cameraPos = vec3(0.0, 0.0, 5.0);
    vec3 cameraDir = normalize(vec3(uv * 2.0 - 1.0, -1.0));
    
    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.01;
    float stepSize = 0.01;
    
    // Raymarch loop
    float dist = 0.0;
    vec3 pos = cameraPos;
    for (int i = 0; i < 128; i++)
    {
        dist = scene(pos);
        if (dist < minDist)
            break;
        pos += cameraDir * dist * stepSize;
    }
    
    // Calculate color
    vec3 color = vec3(0.0);
    if (dist < minDist)
    {
        // Metaball color
        color = vec3(1.0, 0.5, 0.0);
    }
    else
    {
        // Background color
        color = vec3(0.0, 0.0, 0.0);
    }
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}

// Metaball scene function
float scene(vec3 pos)
{
    float dist = 100.0;
    
    // Metaball 1
    vec3 metaball1 = vec3(0.0, 0.0, 0.0);
    dist = min(dist, metaball(pos, metaball1, 0.5));
    
    // Metaball 2
    vec3 metaball2 = vec3(2.0, 0.0, 0.0);
    dist = min(dist, metaball(pos, metaball2, 0.5));
    
    // Metaball 3
    vec3 metaball3 = vec3(-2.0, 0.0, 0.0);
    dist = min(dist, metaball(pos, metaball3, 0.5));
    
    return dist;
}

// Metaball function
float metaball(vec3 pos, vec3 center, float radius)
{
    float d = length(pos - center) - radius;
    return d;
}