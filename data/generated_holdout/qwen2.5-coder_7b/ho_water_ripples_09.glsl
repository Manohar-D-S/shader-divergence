void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates
    vec2 uv = fragCoord / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Center the origin at the center of the screen

    // Time-based parameters
    float time = iTime * 0.5; // Adjust the speed of the caustics

    // Glossy pool surface
    float glossiness = 0.8; // Adjust the glossiness of the surface
    float specular = pow(max(dot(normalize(uv), normalize(vec2(0.5, 1.0))), 0.0), glossiness);
    vec3 surfaceColor = vec3(0.0, 0.3, 0.5) * specular; // Blueish color for the pool surface

    // Caustics
    float causticScale = 0.2; // Adjust the scale of the caustics
    float causticIntensity = 0.5; // Adjust the intensity of the caustics
    float caustic = sin(uv.x * causticScale + time) * sin(uv.y * causticScale + time) * causticIntensity;
    surfaceColor += vec3(1.0, 1.0, 0.0) * caustic; // Yellowish color for the caustics

    // Final color
    fragColor = vec4(surfaceColor, 1.0);
}