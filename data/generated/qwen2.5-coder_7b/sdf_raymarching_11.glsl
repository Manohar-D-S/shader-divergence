out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Function to calculate the distance to a metaball
float metaball(vec3 p, vec3 pos, float scale) {
    return length(p - pos) - scale;
}

// Function to calculate the distance to the scene
float scene(vec3 p) {
    float d1 = metaball(p, vec3(0.0, 0.0, 0.0), 0.5 + 0.2 * sin(iTime));
    float d2 = metaball(p, vec3(1.0, 0.0, 0.0), 0.5 + 0.2 * cos(iTime));
    float d3 = metaball(p, vec3(0.0, 1.0, 0.0), 0.5 + 0.2 * sin(2.0 * iTime));
    return min(min(d1, d2), d3);
}

// Function to calculate the normal at a point
vec3 normal(vec3 p) {
    const float h = 0.001;
    vec3 n = vec3(
        scene(vec3(p.x + h, p.y, p.z)) - scene(vec3(p.x - h, p.y, p.z)),
        scene(vec3(p.x, p.y + h, p.z)) - scene(vec3(p.x, p.y - h, p.z)),
        scene(vec3(p.x, p.y, p.z + h)) - scene(vec3(p.x, p.y, p.z - h))
    );
    return normalize(n);
}

// Function to calculate the lighting
vec3 lighting(vec3 p, vec3 n) {
    vec3 lightPos = vec3(2.0, 2.0, 2.0);
    vec3 lightDir = normalize(lightPos - p);
    float diffuse = max(dot(n, lightDir), 0.0);
    vec3 ambient = vec3(0.1, 0.1, 0.1);
    vec3 diffuseColor = vec3(1.0, 0.0, 0.0);
    return ambient + diffuse * diffuseColor;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 rayOrigin = vec3(0.0, 0.0, -5.0);
    vec3 rayDirection = normalize(vec3(uv, 1.0));

    float t = 0.0;
    float maxDist = 100.0;
    float minDist = 0.01;

    while (t < maxDist) {
        vec3 p = rayOrigin + rayDirection * t;
        float d = scene(p);
        if (d < minDist) break;
        t += d;
    }

    if (t >= maxDist) {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }

    vec3 p = rayOrigin + rayDirection * t;
    vec3 n = normal(p);
    vec3 color = lighting(p, n);

    fragColor = vec4(color, 1.0);
}