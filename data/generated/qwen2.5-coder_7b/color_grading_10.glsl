out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;

    // Time-based gradient
    float gradient = uv.y + iTime * 0.5;

    // Simulate HDR values
    vec3 hdrColor = vec3(gradient, gradient * 0.5, gradient * 0.25);

    // Filmic tonemapping
    vec3 filmic = hdrColor * (1.0 + hdrColor * 0.5) / (1.0 + hdrColor);

    // SRGB gamma correction
    fragColor = vec4(pow(filmic, vec3(1.0 / 2.2)), 1.0);
}