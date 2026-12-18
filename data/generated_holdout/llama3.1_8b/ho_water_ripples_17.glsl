void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1;

    // Caustics
    vec2 caustics = vec2(
        sin((uv.x + time) * 10.0),
        sin((uv.y + time) * 10.0)
    );

    // Normal
    vec3 normal = vec3(
        sin(caustics.x * 3.14),
        cos(caustics.y * 3.14),
        sin(caustics.x * 3.14 + caustics.y * 3.14)
    );

    // Light direction
    vec3 lightDir = normalize(vec3(1.0, 1.0, 1.0));

    // Diffuse
    float diffuse = max(0.0, dot(normal, lightDir));

    // Specular
    vec3 viewDir = normalize(vec3(uv, 1.0));
    vec3 halfDir = normalize(lightDir + viewDir);
    float specular = pow(max(0.0, dot(normal, halfDir)), 16.0);

    // Color
    vec3 col = vec3(
        0.1 + diffuse * 0.5,
        0.1 + diffuse * 0.5,
        0.1 + diffuse * 0.5
    );

    // Caustics intensity
    float causticsIntensity = 0.5 + sin((uv.x + time) * 10.0) * 0.5;

    // Final color
    col += col * causticsIntensity * 0.5;

    // Gamma correction
    col = pow(col, vec3(1.0 / 2.2));

    fragColor = vec4(col, 1.0);
}