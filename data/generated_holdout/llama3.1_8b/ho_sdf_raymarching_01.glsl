void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    // Rotation
    float t = iTime * 0.1;
    vec3 pos = vec3(
        sin(t) * 0.5 + uv.x,
        sin(t + 1.5708) * 0.5 + uv.y,
        cos(t) * 0.5
    );

    // Raymarching
    float depth = 0.0;
    vec3 ray = normalize(vec3(uv, 1.0));
    for (int i = 0; i < 64; i++) {
        vec3 p = pos + ray * depth;
        if (p.x < -1.0 || p.x > 1.0 || p.y < -1.0 || p.y > 1.0 || p.z < -1.0 || p.z > 1.0) {
            break;
        }
        depth += 0.1;
    }

    // Lighting
    vec3 lightDir = normalize(vec3(0.0, 0.0, 1.0));
    float diffuse = max(0.0, dot(ray, lightDir));
    float ambient = 0.2;

    // Shadowing
    vec3 shadowRay = normalize(pos - lightDir * 2.0);
    float shadowDepth = 0.0;
    for (int i = 0; i < 16; i++) {
        vec3 p = pos + shadowRay * shadowDepth;
        if (p.x < -1.0 || p.x > 1.0 || p.y < -1.0 || p.y > 1.0 || p.z < -1.0 || p.z > 1.0) {
            break;
        }
        shadowDepth += 0.1;
    }
    float shadow = smoothstep(0.0, 1.0, shadowDepth);

    // Color
    vec3 col = vec3(0.0);
    if (depth < 4.0) {
        col = vec3(diffuse, diffuse, diffuse);
    } else {
        col = vec3(ambient, ambient, ambient);
    }
    col *= 1.0 - shadow;

    fragColor = vec4(col, 1.0);
}