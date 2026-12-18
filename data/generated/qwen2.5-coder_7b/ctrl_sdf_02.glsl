void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Resolution
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Normalize to [-1, 1]
    uv.x *= iResolution.x / iResolution.y; // Aspect ratio correction

    // Camera parameters
    vec3 ro = vec3(0.0, 0.0, 5.0); // Camera position
    vec3 rd = normalize(vec3(uv, -1.0)); // Ray direction

    // Torus parameters
    float torusRadius = 1.0;
    float tubeRadius = 0.3;
    float torusScale = 1.0;

    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.01;
    float step = 0.01;

    // Lighting parameters
    vec3 lightPos = vec3(2.0, 2.0, 2.0);
    vec3 lightColor = vec3(1.0, 1.0, 1.0);
    vec3 ambientColor = vec3(0.1, 0.1, 0.1);

    // Raymarch loop
    float t = 0.0;
    for (int i = 0; i < 128; i++)
    {
        vec3 p = ro + rd * t;
        float d = sdTorus(p, torusRadius, tubeRadius);
        if (d < minDist)
        {
            vec3 n = calcNormal(p, d);
            vec3 lightDir = normalize(lightPos - p);
            float diffuse = max(dot(n, lightDir), 0.0);
            vec3 color = vec3(1.0, 0.0, 0.0) * diffuse + ambientColor;
            fragColor = vec4(color, 1.0);
            return;
        }
        t += d * step;
        if (t > maxDist)
        {
            fragColor = vec4(ambientColor, 1.0);
            return;
        }
    }

    fragColor = vec4(ambientColor, 1.0);
}

// Torus distance function
float sdTorus(vec3 p, float torusRadius, float tubeRadius)
{
    vec2 q = vec2(length(p.xz) - torusRadius, p.y);
    return length(q) - tubeRadius;
}

// Normal calculation
vec3 calcNormal(vec3 p, float d)
{
    vec2 e = vec2(0.001, 0.0);
    vec3 n = vec3(
        sdTorus(p + e.xyy, torusRadius, tubeRadius) - d,
        sdTorus(p + e.yxy, torusRadius, tubeRadius) - d,
        sdTorus(p + e.yyx, torusRadius, tubeRadius) - d
    );
    return normalize(n);
}