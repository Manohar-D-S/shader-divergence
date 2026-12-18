void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime;
    vec2 res = iResolution.xy;

    // Smoke plume parameters
    float smokeSpeed = 0.1;
    float smokeSpread = 0.2;
    float smokeFade = 0.5;

    // Calculate smoke height
    float smokeHeight = sin((uv.x + time * smokeSpeed) * 10.0) * 0.5 + 0.5;

    // Calculate smoke density
    float smokeDensity = smoothstep(0.0, smokeSpread, abs(uv.y - smokeHeight));

    // Calculate smoke color
    vec3 smokeColor = vec3(0.5, 0.5, 0.5);
    smokeColor *= 1.0 - smoothstep(0.0, smokeFade, smokeDensity);

    // Combine smoke color with background
    vec3 col = mix(vec3(0.0), smokeColor, smokeDensity);

    // Output to screen
    fragColor = vec4(col, 1.0);
}