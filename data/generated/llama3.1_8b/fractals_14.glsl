void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord/iResolution.xy;
    vec2 c = uv * 2.0 - 1.0;
    float t = iTime * 0.1;

    float x = abs(c.x);
    float y = abs(c.y);

    float z = 0.0;
    float i = 0.0;

    for (i = 0.0; i < 256.0; i++) {
        float temp = x*x - y*y + z;
        y = abs(x*y + c.y);
        x = temp;
        z += 0.0001;
    }

    vec3 col = vec3(0.0);
    if (x < 2.0 && y < 2.0) {
        col = vec3(1.0);
    } else {
        col = vec3(0.0);
    }

    col *= 1.0 - smoothstep(0.0, 0.5, t);
    col *= 1.0 - smoothstep(0.0, 0.5, sin(t));

    fragColor = vec4(col, 1.0);
}