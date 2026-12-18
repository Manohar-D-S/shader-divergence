void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Layer 1: Simple noise
    float noise = snoise(vec3(uv*10.0, iTime*0.1));
    col += vec3(0.5, 0.7, 0.9) * (noise + 1.0) * 0.5;

    // Layer 2: Soft noise with frequency modulation
    float freq = 5.0 + sin(iTime*0.1) * 2.0;
    float noise2 = snoise(vec3(uv*freq, iTime*0.01));
    col += vec3(0.2, 0.4, 0.6) * (noise2 + 1.0) * 0.5;

    // Layer 3: Soft noise with octaves
    float octaves = 4.0;
    float lacunarity = 2.0;
    float gain = 0.5;
    float noise3 = snoise(vec3(uv*10.0, iTime*0.001), octaves, lacunarity, gain);
    col += vec3(0.1, 0.3, 0.5) * (noise3 + 1.0) * 0.5;

    // Output
    fragColor = vec4(col, 1.0);
}