// Main shader
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Get the current time and resolution
    float time = iTime;
    vec2 res = iResolution.xy;

    // Calculate the gradient values
    float x = (fragCoord.x / res.x) * 2.0 - 1.0;
    float y = (fragCoord.y / res.y) * 2.0 - 1.0;
    float r = length(vec2(x, y));
    float g = r;
    float b = r;

    // Apply filmic tonemapping
    float exposure = 1.0; // adjust this value to change the brightness
    float white = 1.0;
    float black = 0.0;
    float toneMapped = filmicTonemap(r, exposure, white, black);

    // Output the final color
    fragColor = vec4(toneMapped * vec3(r, g, b), 1.0);
}

// Filmic tonemapping function
float filmicTonemap(float value, float exposure, float white, float black) {
    float a = 0.0024;
    float b = 0.1593;
    float c = 0.01887;
    float d = 0.12;
    float e = 0.015;

    float toneMapped = (value * (1.0 + a * value)) / (1.0 + b * value + c * pow(value, 1.2) + d * pow(value, 1.4) + e * pow(value, 1.6));
    toneMapped = toneMapped * (1.0 + exposure) - exposure;
    toneMapped = clamp(toneMapped, black, white);
    return toneMapped;
}