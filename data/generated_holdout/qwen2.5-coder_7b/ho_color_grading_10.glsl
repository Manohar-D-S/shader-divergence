void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize pixel coordinates to [0, 1]
    vec2 uv = fragCoord / iResolution.xy;

    // Time-based gradient
    float t = iTime * 0.5; // Adjust the speed of the gradient
    float gradient = smoothstep(0.0, 1.0, uv.y + t);

    // Filmic tonemapping
    float exposure = 2.0; // Adjust exposure for the tonemapped gradient
    float gamma = 2.2; // Gamma correction for the tonemapped gradient
    vec3 filmic = gradient * exposure;
    filmic = filmic / (filmic + 1.0);
    filmic = pow(filmic, vec3(1.0 / gamma));

    // Set the final color
    fragColor = vec4(filmic, 1.0);
}