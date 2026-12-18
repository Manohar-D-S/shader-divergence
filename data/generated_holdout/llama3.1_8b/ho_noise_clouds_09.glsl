void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Layer 1: Simple noise
    float noise = snoise(vec3(uv*10.0, iTime*0.1));
    col += vec3(0.5, 0.7, 0.9) * (noise + 1.0) * 0.5;

    // Layer 2: Softened noise
    float softNoise = snoise(vec3(uv*5.0, iTime*0.2));
    col += vec3(0.2, 0.3, 0.4) * (softNoise + 1.0) * 0.5 * 0.5;

    // Layer 3: Layered noise
    float layeredNoise = snoise(vec3(uv*2.0, iTime*0.3));
    col += vec3(0.1, 0.2, 0.3) * (layeredNoise + 1.0) * 0.5 * 0.5 * 0.5;

    // Output
    fragColor = vec4(col, 1.0);
}