// Shadertoy
void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime;

    // Smoke
    float smoke = 0.0;
    vec3 smokePos = vec3(uv, 0.0);
    smoke += sin(smokePos.x * 10.0 + t * 0.1) * 0.5;
    smoke += sin(smokePos.y * 10.0 + t * 0.2) * 0.5;
    smoke += sin(smokePos.z * 10.0 + t * 0.3) * 0.5;
    smoke = clamp(smoke, 0.0, 1.0);

    // Ember
    float ember = 0.0;
    vec3 emberPos = vec3(uv, 0.0);
    ember += sin(emberPos.x * 10.0 + t * 0.1) * 0.5;
    ember += sin(emberPos.y * 10.0 + t * 0.2) * 0.5;
    ember += sin(emberPos.z * 10.0 + t * 0.3) * 0.5;
    ember = clamp(ember, 0.0, 1.0);

    // Combine smoke and ember
    float combined = (smoke + ember) * 0.5;

    // Color
    vec3 col = vec3(1.0, 0.5, 0.2);
    col *= combined;

    // Lighting
    vec3 lightDir = normalize(vec3(0.5, 0.5, 1.0));
    float light = clamp(dot(col, lightDir), 0.0, 1.0);

    // Output
    fragColor = vec4(col * light, 1.0);
}