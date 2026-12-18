void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Resolution
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Camera parameters
    vec3 cameraPos = vec3(0.0, 0.0, 5.0);
    vec3 cameraDir = normalize(vec3(uv, -1.0));

    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.01;
    float stepSize = 0.01;
    float epsilon = 0.001;

    // Torus parameters
    float torusRadius = 1.0;
    float tubeRadius = 0.3;

    // Lighting parameters
    vec3 lightPos = vec3(2.0, 2.0, 2.0);
    vec3 lightColor = vec3(1.0, 1.0, 1.0);
    vec3 ambientColor = vec3(0.1, 0.1, 0.1);

    // Raymarch loop
    float dist = 0.0;
    vec3 pos = cameraPos;
    for (int i = 0; i < 128; i++)
    {
        dist = scene(pos);
        if (dist < epsilon)
            break;
        pos += cameraDir * dist;
    }

    // Calculate normal
    vec3 normal = calcNormal(pos);

    // Calculate lighting
    vec3 lightDir = normalize(lightPos - pos);
    float diffuse = max(dot(normal, lightDir), 0.0);
    vec3 diffuseColor = lightColor * diffuse;

    // Final color
    vec3 color = ambientColor + diffuseColor;

    // Output color
    fragColor = vec4(color, 1.0);
}

// Scene function to calculate distance to the torus
float scene(vec3 p)
{
    vec2 q = vec2(length(p.xz) - torusRadius, p.y);
    return length(q) - tubeRadius;
}

// Normal calculation
vec3 calcNormal(vec3 p)
{
    float e = 0.001;
    vec3 n = vec3(
        scene(vec3(p.x + e, p.y, p.z)) - scene(vec3(p.x - e, p.y, p.z)),
        scene(vec3(p.x, p.y + e, p.z)) - scene(vec3(p.x, p.y - e, p.z)),
        scene(vec3(p.x, p.y, p.z + e)) - scene(vec3(p.x, p.y, p.z - e))
    );
    return normalize(n);
}