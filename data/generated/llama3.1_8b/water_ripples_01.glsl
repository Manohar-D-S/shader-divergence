void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 1.0 + 0.1*sin(iTime);
    vec3 col = vec3(0.0);

    // Caustics
    vec3 lightPos = vec3(0.5, 0.5, 0.5);
    vec3 lightDir = normalize(lightPos - uv*vec2(1.0, 1.0));
    float lightDist = length(lightPos - uv*vec2(1.0, 1.0));
    float caustic = smoothstep(0.1, 0.5, lightDist);
    col += caustic * vec3(1.0, 0.5, 0.0);

    // Shimmering effect
    float shimmer = sin(iTime + uv.x*10.0 + uv.y*20.0);
    col += shimmer * vec3(0.5, 0.5, 1.0);

    // Pool surface
    col += vec3(0.1, 0.1, 0.1);

    fragColor = vec4(col, 1.0);
}