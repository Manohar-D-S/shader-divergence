uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float noise = 0.0;
    float amp = 1.0;

    for (int i = 0; i < 6; i++) {
        noise += amp * snoise(vec3(uv, iTime + float(i)));
        amp *= 0.5;
    }

    noise = pow(noise, 2.0);

    vec3 col = vec3(noise);
    col = mix(vec3(0.0), col, 0.5 + 0.5 * sin(iTime));

    fragColor = vec4(col, 1.0);
}