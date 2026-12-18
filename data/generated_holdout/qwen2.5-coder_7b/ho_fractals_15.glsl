// Shadertoy IFS Kaleidoscope Fractal
// By Your Name Here

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float angle = time * 0.1;
    float scale = 1.0 - sin(time * 0.2) * 0.2;

    vec2 p = uv;
    for (int i = 0; i < 8; i++)
    {
        vec2 q = p;
        q.x = abs(q.x);
        q.y = abs(q.y);
        q = min(q, vec2(1.0 - q));
        q = q * 2.0 - 1.0;
        q = q * scale + uv;
        q = rotate(q, angle * i);
        p = min(p, q);
    }

    float dist = length(p);
    float color = 1.0 - smoothstep(0.01, 0.02, dist);
    color = pow(color, 2.0);

    fragColor = vec4(vec3(color), 1.0);
}

vec2 rotate(vec2 v, float a)
{
    float s = sin(a);
    float c = cos(a);
    return mat2(c, -s, s, c) * v;
}