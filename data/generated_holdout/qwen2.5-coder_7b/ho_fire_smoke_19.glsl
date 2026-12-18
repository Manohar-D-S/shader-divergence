void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;

    // Glowing embers
    float ember = sin(uv.x * scale + time) * cos(uv.y * scale + time) * 0.5 + 0.5;
    ember = pow(ember, 2.0);

    // Drifting smoke
    vec2 smokeUv = uv + vec2(sin(time + uv.x * 10.0), cos(time + uv.y * 10.0)) * 0.05;
    float smoke = sin(smokeUv.x * scale + time) * cos(smokeUv.y * scale + time) * 0.5 + 0.5;
    smoke = pow(smoke, 2.0);

    // Combine ember and smoke
    float finalColor = max(ember, smoke) * 1.5;

    // Color grading
    fragColor = vec4(vec3(finalColor), 1.0);
    fragColor.rgb = pow(fragColor.rgb, vec3(1.0 / 2.2));
}