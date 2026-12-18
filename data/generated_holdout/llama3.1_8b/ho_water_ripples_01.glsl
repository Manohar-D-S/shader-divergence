void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1;

    // Caustics
    vec3 caustic = caustic(uv, time);
    vec3 normal = normalFromCaustic(caustic);

    // Lighting
    vec3 lightDir = normalize(vec3(0.5, 0.5, 1.0));
    float diffuse = max(0.0, dot(normal, lightDir));
    vec3 color = vec3(diffuse);

    // Glossy pool surface
    vec3 poolColor = vec3(0.1, 0.2, 0.3);
    vec3 glossyColor = poolColor + (color - poolColor) * pow(max(0.0, dot(normal, lightDir)), 16.0);

    // Combine caustics and glossy surface
    fragColor = vec4(glossyColor + caustic, 1.0);
}

// Caustic function
vec3 caustic(vec2 uv, float time) {
    float freq = 10.0;
    float amp = 0.1;
    vec2 causticUV = uv * freq + vec2(sin(time), cos(time));
    return vec3(sin(causticUV.x), cos(causticUV.y), 0.0) * amp;
}

// Normal from caustic function
vec3 normalFromCaustic(vec3 caustic) {
    return normalize(caustic);
}