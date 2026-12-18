void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;

    // Calculate the gradient values
    float gradient = uv.x + uv.y;

    // Apply filmic tone mapping
    float exposure = 1.0;
    float gamma = 2.2;
    float toneMapped = pow(gradient, 1.0 / (exposure * gamma));

    // Apply a simple color gradient
    vec3 color = vec3(toneMapped);

    // Output the final color
    fragColor = vec4(color, 1.0);
}