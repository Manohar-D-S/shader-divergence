void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    // Pool surface parameters
    float depth = 0.1;
    float glossiness = 0.8;
    float causticIntensity = 0.5;

    // Light parameters
    vec3 lightDir = normalize(vec3(0.5, 1.0, -1.0));
    vec3 lightColor = vec3(1.0, 1.0, 1.0);

    // Caustic parameters
    float causticScale = 0.1;
    float causticSpeed = 0.5;

    // Glossy surface
    vec3 normal = normalize(vec3(uv.x, uv.y, depth));
    vec3 viewDir = normalize(-uv);
    vec3 reflectDir = reflect(viewDir, normal);
    float specular = pow(max(dot(reflectDir, lightDir), 0.0), glossiness);

    // Caustics
    vec2 causticUV = uv * causticScale + vec2(time * causticSpeed, time * causticSpeed * 0.5);
    float caustic = sin(causticUV.x * 10.0) * cos(causticUV.y * 10.0) * 0.5 + 0.5;
    caustic = smoothstep(0.4, 0.6, caustic);
    caustic *= causticIntensity;

    // Final color
    vec3 diffuse = max(dot(normal, lightDir), 0.0) * lightColor;
    vec3 finalColor = (diffuse + specular) * (1.0 + caustic);

    fragColor = vec4(finalColor, 1.0);
}