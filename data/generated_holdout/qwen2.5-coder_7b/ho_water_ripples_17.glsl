void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    vec3 lightDir = normalize(vec3(0.5, 0.5, 1.0));
    vec3 normal = normalize(vec3(uv.x, uv.y, 1.0));
    float diffuse = max(dot(normal, lightDir), 0.0);
    vec3 color = vec3(0.0, 0.0, 1.0) * diffuse;

    // Caustics
    float caustic = sin(uv.x * 10.0 + time) * sin(uv.y * 10.0 + time) * 0.5 + 0.5;
    color += vec3(1.0, 1.0, 0.0) * caustic * diffuse;

    // Reflection
    vec3 reflectionDir = reflect(-lightDir, normal);
    float specular = pow(max(dot(reflectionDir, uv), 0.0), 32.0);
    color += vec3(1.0, 1.0, 1.0) * specular * diffuse;

    // Glossiness
    color *= 0.8;

    fragColor = vec4(color, 1.0);
}