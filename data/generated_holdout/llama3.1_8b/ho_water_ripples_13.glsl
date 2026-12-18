void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime;

    // Caustics
    float caustic = 0.0;
    for (int i = 0; i < 10; i++) {
        vec2 causticUV = vec2(uv.x + sin(time + float(i)) * 0.1, uv.y + cos(time + float(i)) * 0.1);
        caustic += sin(causticUV.x * 10.0) * sin(causticUV.y * 10.0);
    }
    caustic = (caustic + 1.0) / 2.0;

    // Glossy pool surface
    vec3 col = vec3(0.0);
    vec3 lightDir = normalize(vec3(0.5, 0.5, 1.0));
    vec3 normal = vec3(0.0);
    normal.xy = vec2(sin(time), cos(time));
    float diffuse = max(0.0, dot(normal, lightDir));
    col += diffuse * vec3(0.2, 0.2, 0.2);

    // Caustics
    col += caustic * vec3(0.5, 0.5, 0.5);

    // Specular
    vec3 viewDir = normalize(vec3(0.0, 0.0, -1.0));
    vec3 halfDir = normalize(lightDir + viewDir);
    float specular = pow(max(0.0, dot(normal, halfDir)), 16.0);
    col += specular * vec3(1.0, 1.0, 1.0);

    // Output
    fragColor = vec4(col, 1.0);
}