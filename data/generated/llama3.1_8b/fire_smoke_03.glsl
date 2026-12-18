void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Smoke
    float smoke = 0.0;
    vec3 smokeCol = vec3(0.5, 0.5, 0.5);
    vec3 smokeDir = vec3(0.0, 0.0, 1.0);
    float smokeSpeed = 0.05;
    float smokeDist = length(uv - 0.5);
    smoke = smoothstep(0.0, 0.1, smokeDist);
    col += smokeCol * (1.0 - smoke) * (1.0 - smoothstep(0.0, 0.1, smokeDist));

    // Ember
    float ember = 0.0;
    vec3 emberCol = vec3(1.0, 0.5, 0.0);
    vec3 emberDir = vec3(0.0, 0.0, 1.0);
    float emberSpeed = 0.05;
    float emberDist = length(uv - 0.5);
    ember = smoothstep(0.0, 0.1, emberDist);
    col += emberCol * (1.0 - ember) * (1.0 - smoothstep(0.0, 0.1, emberDist));

    // Glow
    float glow = 0.0;
    vec3 glowCol = vec3(1.0, 1.0, 1.0);
    float glowDist = length(uv - 0.5);
    glow = smoothstep(0.0, 0.1, glowDist);
    col += glowCol * (1.0 - glow) * (1.0 - smoothstep(0.0, 0.1, glowDist));

    // Time
    float time = iTime * 0.1;
    col += sin(time) * 0.1;

    // Final color
    col = pow(col, vec3(2.2));
    fragColor = vec4(col, 1.0);
}