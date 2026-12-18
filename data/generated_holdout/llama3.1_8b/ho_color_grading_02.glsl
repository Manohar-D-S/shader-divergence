void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;

    // Calculate the gradient value
    float gradient = uv.x + uv.y;

    // Apply filmic tone mapping
    float exposure = 1.0;
    float contrast = 1.0;
    float white = 1.0;
    float black = 0.0;
    float gamma = 2.2;

    float linear = gradient;
    float log = log2(1.0 + linear);
    float log2 = log2(1.0 + log);
    float log3 = log2(1.0 + log2);
    float log4 = log2(1.0 + log3);

    float toneMapped = (log4 * white) / (log4 * white + (1.0 - black) * (1.0 + log4));
    toneMapped = pow(toneMapped, 1.0 / gamma);

    // Apply contrast and exposure
    toneMapped = (toneMapped - black) / (white - black);
    toneMapped = toneMapped * contrast + black;
    toneMapped = toneMapped * exposure;

    // Output the final color
    fragColor = vec4(toneMapped, toneMapped, toneMapped, 1.0);
}