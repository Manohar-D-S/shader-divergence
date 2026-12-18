void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float t = iTime * 0.5;

    // Caustic effect parameters
    float causticScale = 0.1;
    float causticSpeed = 0.5;

    // Glossy surface parameters
    float glossiness = 0.5;
    float specularPower = 16.0;

    // Light position
    vec3 lightPos = vec3(0.0, 1.0, 0.0);

    // Camera position
    vec3 camPos = vec3(0.0, 0.0, 2.0);

    // Surface position
    vec3 surfPos = vec3(uv * 2.0 - 1.0, 0.0);

    // Surface normal
    vec3 surfNormal = normalize(vec3(0.0, 1.0, 0.0));

    // Light direction
    vec3 lightDir = normalize(lightPos - surfPos);

    // Reflection direction
    vec3 reflectDir = reflect(-lightDir, surfNormal);

    // Caustic effect
    float caustic = sin(surfPos.x * causticScale + surfPos.y * causticScale + t * causticSpeed) * 0.5 + 0.5;
    caustic = pow(caustic, 2.0);

    // Ambient light
    vec3 ambient = vec3(0.1, 0.1, 0.1);

    // Diffuse light
    vec3 diffuse = max(dot(lightDir, surfNormal), 0.0) * vec3(0.8, 0.8, 1.0);

    // Specular light
    vec3 specular = pow(max(dot(reflectDir, surfPos), 0.0), specularPower) * vec3(1.0, 1.0, 1.0);

    // Final color
    vec3 color = ambient + diffuse + specular * caustic;

    // Glossy effect
    color = mix(color, vec3(1.0, 1.0, 1.0), glossiness);

    // Output color
    fragColor = vec4(color, 1.0);
}