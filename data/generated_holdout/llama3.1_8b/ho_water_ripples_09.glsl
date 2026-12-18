void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Caustic pattern
    vec2 caustic = vec2(
        sin(uv.x * 10.0 + t),
        sin(uv.y * 10.0 + t)
    );

    // Normal vector
    vec3 normal = vec3(
        sin(caustic.x * 3.14),
        cos(caustic.y * 3.14),
        0.0
    );

    // Light direction
    vec3 lightDir = normalize(vec3(
        sin(t * 3.14),
        cos(t * 3.14),
        1.0
    ));

    // Material properties
    vec3 diffuse = vec3(0.5, 0.5, 0.5);
    vec3 specular = vec3(1.0, 1.0, 1.0);
    float shininess = 10.0;

    // Lighting calculation
    vec3 light = diffuse * max(0.0, dot(normal, lightDir)) + specular * pow(max(0.0, dot(normal, lightDir)), shininess);

    // Output color
    fragColor = vec4(light, 1.0);
}