void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime * 0.1;
    vec2 res = iResolution.xy;

    // Ember parameters
    float emberSize = 0.2;
    float emberSpeed = 0.1;
    float emberColor = 0.5;

    // Smoke parameters
    float smokeSpeed = 0.05;
    float smokeDensity = 0.1;

    // Calculate ember position
    vec2 emberPos = vec2(sin(time + uv.x * 10.0), cos(time + uv.y * 10.0));
    emberPos *= emberSize;

    // Calculate smoke position
    vec2 smokePos = vec2(sin(time + uv.x * 5.0), cos(time + uv.y * 5.0));
    smokePos *= smokeSize;

    // Calculate distance from ember and smoke
    float emberDist = length(uv - emberPos);
    float smokeDist = length(uv - smokePos);

    // Calculate color
    vec3 color = vec3(0.0);
    if (emberDist < emberSize) {
        color += vec3(emberColor, emberColor, emberColor) * (1.0 - emberDist / emberSize);
    }
    if (smokeDist < smokeSize) {
        color += vec3(0.5, 0.5, 0.5) * (1.0 - smokeDist / smokeSize);
    }

    // Add glow effect
    color += vec3(0.1, 0.1, 0.1) * (1.0 - emberDist / (emberSize * 2.0));

    // Output color
    fragColor = vec4(color, 1.0);
}