uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x/iResolution.y;

    float time = iTime * 10.0;

    float wave = sin((uv.x + time) * 10.0) * 0.1;
    wave += sin((uv.y + time) * 10.0) * 0.1;
    wave += sin((uv.x + uv.y + time) * 10.0) * 0.1;

    vec3 col = vec3(0.0);
    col += vec3(wave, wave, wave) * 0.5 + 0.5;
    col = pow(col, vec3(2.2));

    fragColor = vec4(col, 1.0);
}