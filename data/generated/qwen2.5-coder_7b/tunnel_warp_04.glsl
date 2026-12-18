uniform vec2 iResolution; // screen resolution (width, height)
uniform float iTime; // shader playback time (in seconds)

out vec4 FragColor;

// Function to create a simple tunnel geometry
vec3 tunnel(vec3 p) {
    float t = iTime * 0.5;
    p.xz += sin(p.y + t) * 2.0;
    p.y += cos(p.x + t) * 2.0;
    return p;
}

// Function to calculate the distance to the tunnel
float tunnelDist(vec3 p) {
    p = tunnel(p);
    return length(p) - 1.0;
}

// Function to calculate the normal at a point
vec3 tunnelNormal(vec3 p) {
    float e = 0.001;
    vec3 n = vec3(
        tunnelDist(vec3(p.x + e, p.y, p.z)) - tunnelDist(vec3(p.x - e, p.y, p.z)),
        tunnelDist(vec3(p.x, p.y + e, p.z)) - tunnelDist(vec3(p.x, p.y - e, p.z)),
        tunnelDist(vec3(p.x, p.y, p.z + e)) - tunnelDist(vec3(p.x, p.y, p.z - e))
    );
    return normalize(n);
}

// Function to calculate the lighting
vec3 tunnelLighting(vec3 p, vec3 n) {
    vec3 lightDir = normalize(vec3(1.0, 1.0, 1.0));
    float diffuse = max(dot(n, lightDir), 0.0);
    vec3 specular = vec3(1.0) * pow(diffuse, 32.0);
    return vec3(0.5, 0.5, 1.0) * (diffuse + specular);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, -10.0);
    vec3 rd = normalize(vec3(uv, 1.0));

    vec3 col = vec3(0.0);
    float t = 0.0;
    for (int i = 0; i < 64; i++) {
        vec3 p = ro + rd * t;
        float d = tunnelDist(p);
        if (d < 0.01) {
            vec3 n = tunnelNormal(p);
            col = tunnelLighting(p, n);
            break;
        }
        t += d;
    }

    fragColor = vec4(col, 1.0);
}