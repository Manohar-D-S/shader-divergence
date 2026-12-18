void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float t = iTime;
    vec2 res = iResolution.xy;

    // Smoke plume parameters
    float smokeSpeed = 0.1;
    float smokeSpread = 0.2;
    float smokeFade = 0.5;

    // Calculate smoke plume position and size
    float plumeX = sin(t * smokeSpeed + uv.x * smokeSpread) * 0.5 + 0.5;
    float plumeY = sin(t * smokeSpeed + uv.y * smokeSpread) * 0.5 + 0.5;

    // Calculate smoke plume color
    vec3 smokeColor = vec3(0.5, 0.5, 0.5);
    vec3 smokeFadeColor = vec3(0.2, 0.2, 0.2);

    // Calculate final color
    float distance = length((uv - plumeX) * res);
    float fade = smoothstep(0.0, smokeFade, distance);
    vec3 color = mix(smokeColor, smokeFadeColor, fade);

    // Output final color
    fragColor = vec4(color, 1.0);
}