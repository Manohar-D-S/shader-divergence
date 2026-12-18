uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 col = vec3(0.0);

    // Ember field
    float dist = length(uv);
    float radius = 0.5 + sin(iTime + dist * 10.0) * 0.1;
    float alpha = smoothstep(0.0, 1.0, radius - dist);
    col += vec3(1.0, 0.5, 0.0) * alpha;

    // Smoke
    float smokeDist = length(uv - vec2(0.5, 0.5));
    float smokeRadius = 0.2 + sin(iTime + smokeDist * 5.0) * 0.05;
    float smokeAlpha = smoothstep(0.0, 1.0, smokeRadius - smokeDist);
    col += vec3(0.8, 0.8, 0.8) * smokeAlpha;

    // Glow
    float glow = smoothstep(0.0, 1.0, radius - dist);
    col += vec3(1.0, 1.0, 1.0) * glow * 0.5;

    // Final color
    col = pow(col, vec3(2.2));
    col = mix(col, vec3(0.0), 0.5 - smoothstep(0.0, 1.0, dist));

    fragColor = vec4(col, 1.0);
}