void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime;

    // Ember parameters
    float emberSize = 0.1;
    float emberSpeed = 0.05;
    float emberIntensity = 1.0;

    // Smoke parameters
    float smokeSpeed = 0.1;
    float smokeIntensity = 0.5;

    // Calculate ember position
    float emberX = sin(time * emberSpeed) * emberSize + 0.5;
    float emberY = cos(time * emberSpeed) * emberSize + 0.5;

    // Calculate smoke position
    float smokeX = sin(time * smokeSpeed) * emberSize + 0.5;
    float smokeY = cos(time * smokeSpeed) * emberSize + 0.5;

    // Calculate distance from ember and smoke
    float emberDist = distance(uv, vec2(emberX, emberY));
    float smokeDist = distance(uv, vec2(smokeX, smokeY));

    // Calculate color
    vec3 color = vec3(0.0);
    color += emberIntensity * smoothstep(emberSize, emberSize + 0.01, emberDist);
    color += smokeIntensity * smoothstep(smokeSize, smokeSize + 0.01, smokeDist);

    // Output color
    fragColor = vec4(color, 1.0);
}