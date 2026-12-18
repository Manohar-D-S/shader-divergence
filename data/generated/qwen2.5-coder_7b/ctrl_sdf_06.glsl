// Shadertoy-style GLSL shader for raymarched torus with simple lighting

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Resolution
    vec2 iResolution = vec2(800.0, 600.0);
    
    // Time
    float iTime = 0.0;
    
    // Normalize pixel coordinates to [-1, 1]
    vec2 uv = (fragCoord.xy / iResolution.xy) * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio
    
    // Camera parameters
    vec3 ro = vec3(0.0, 0.0, 5.0); // Camera position
    vec3 rd = normalize(vec3(uv, -1.0)); // Ray direction
    
    // Torus parameters
    float torusRadius = 1.0; // Major radius
    float tubeRadius = 0.3; // Minor radius
    
    // Lighting parameters
    vec3 lightPos = vec3(2.0, 2.0, 2.0); // Light position
    vec3 lightColor = vec3(1.0, 1.0, 1.0); // Light color
    
    // Raymarch parameters
    float maxDist = 100.0; // Maximum raymarch distance
    float minDist = 0.01; // Minimum raymarch distance
    float stepSize = 0.01; // Step size
    
    // Raymarch loop
    float t = 0.0;
    for (int i = 0; i < 128; i++)
    {
        vec3 p = ro + rd * t;
        float d = sdTorus(p, torusRadius, tubeRadius);
        
        if (d < minDist)
        {
            break;
        }
        
        t += d * stepSize;
        
        if (t > maxDist)
        {
            break;
        }
    }
    
    // Calculate normal
    vec3 normal = calcNormal(ro, t, rd);
    
    // Calculate lighting
    vec3 lightDir = normalize(lightPos - (ro + rd * t));
    float diffuse = max(dot(normal, lightDir), 0.0);
    vec3 color = vec3(0.5, 0.3, 0.2) * diffuse;
    
    // Ambient light
    color += vec3(0.1, 0.1, 0.1);
    
    // Output final color
    fragColor = vec4(color, 1.0);
}

// Torus distance function
float sdTorus(vec3 p, float torusRadius, float tubeRadius)
{
    vec2 q = vec2(length(p.xz) - torusRadius, p.y);
    return length(q) - tubeRadius;
}

// Normal calculation
vec3 calcNormal(vec3 ro, float t, vec3 rd)
{
    vec3 p = ro + rd * t;
    vec3 e = vec3(0.001, 0.0, 0.0);
    vec3 n = vec3(
        sdTorus(p + e.xyy, 1.0, 0.3) - sdTorus(p - e.xyy, 1.0, 0.3),
        sdTorus(p + e.yxy, 1.0, 0.3) - sdTorus(p - e.yxy, 1.0, 0.3),
        sdTorus(p + e.yyx, 1.0, 0.3) - sdTorus(p - e.yyx, 1.0, 0.3)
    );
    return normalize(n);
}