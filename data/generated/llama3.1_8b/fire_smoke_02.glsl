void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 col = vec3(0.0);

    float r = sin(iTime + uv.x * 10.0);
    float g = sin(iTime + uv.y * 10.0);
    float b = sin(iTime + uv.x * 10.0 + uv.y * 10.0);

    col = vec3(r, g, b);

    col = mix(col, vec3(1.0), smoothstep(0.1, 0.5, length(uv)));

    col = mix(col, vec3(0.0), smoothstep(0.5, 0.9, length(uv)));

    col = mix(col, vec3(1.0, 0.0, 0.0), smoothstep(0.0, 0.1, length(uv)));

    col = mix(col, vec3(1.0, 0.0, 0.0), smoothstep(0.9, 1.0, length(uv)));

    col = mix(col, vec3(1.0, 1.0, 0.0), smoothstep(0.1, 0.5, length(uv)));

    col = mix(col, vec3(1.0, 1.0, 0.0), smoothstep(0.5, 0.9, length(uv)));

    col = mix(col, vec3(1.0, 0.0, 0.0), smoothstep(0.5, 0.9, length(uv)));

    fragColor = vec4(col, 1.0);
}