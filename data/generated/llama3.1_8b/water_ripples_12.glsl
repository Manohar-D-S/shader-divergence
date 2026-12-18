void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord/iResolution.xy;
    float t = iTime;

    float amp = 0.0;
    float freq = 10.0;
    float speed = 1.0;

    for (int i = 0; i < 10; i++) {
        float r = length(uv);
        float a = sin(r * freq + t * speed);
        amp += a * 0.1;
        freq *= 1.2;
        speed *= 1.05;
    }

    vec3 col = vec3(0.0);
    col += vec3(amp);
    col += vec3(sin(t * 0.1 + uv.x * 10.0));
    col += vec3(sin(t * 0.2 + uv.y * 10.0));

    fragColor = vec4(col, 1.0);
}