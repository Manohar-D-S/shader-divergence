void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;

    vec2 p = uv * scale;
    vec2 q = floor(p);
    vec2 r = p - q;

    float d = 1.0;
    vec2 closestPoint = vec2(0.0);

    for (int y = -1; y <= 1; y++) {
        for (int x = -1; x <= 1; x++) {
            vec2 offset = vec2(float(x), float(y));
            vec2 point = q + offset + fract(sin(q.x + offset.x) * 100.0) * 0.1;
            vec2 diff = r - point;
            float dist = length(diff);

            if (dist < d) {
                d = dist;
                closestPoint = point;
            }
        }
    }

    vec3 color = vec3(0.0);
    color += sin(closestPoint.x * 10.0 + time) * 0.5 + 0.5;
    color += sin(closestPoint.y * 10.0 + time) * 0.5 + 0.5;
    color += sin(closestPoint.x * closestPoint.y * 10.0 + time) * 0.5 + 0.5;

    color = pow(color, vec3(1.0 / 2.2));

    fragColor = vec4(color, 1.0);
}