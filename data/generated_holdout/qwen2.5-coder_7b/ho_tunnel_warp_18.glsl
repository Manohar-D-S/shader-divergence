void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float angle = atan(uv.y, uv.x);
    float radius = length(uv);
    float t = iTime * 0.5;

    angle += t;
    radius = pow(radius, 1.5);

    uv.x = radius * cos(angle);
    uv.y = radius * sin(angle);

    uv += 0.5;
    uv.x *= iResolution.y / iResolution.x;

    vec3 col = vec3(0.0);
    col.r = sin(uv.x * 10.0 + t) * 0.5 + 0.5;
    col.g = sin(uv.y * 10.0 + t) * 0.5 + 0.5;
    col.b = sin(uv.x * uv.y * 10.0 + t) * 0.5 + 0.5;

    fragColor = vec4(col, 1.0);
}