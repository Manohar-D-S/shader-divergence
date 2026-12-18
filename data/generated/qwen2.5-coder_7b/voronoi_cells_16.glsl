// GLSL code for animated Voronoi cells shader

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    vec2 p = uv;
    vec2 q = uv;
    vec2 r = uv;
    vec2 s = uv;

    float d1 = length(p - vec2(cos(time), sin(time)));
    float d2 = length(q - vec2(cos(time + 2.0), sin(time + 2.0)));
    float d3 = length(r - vec2(cos(time + 4.0), sin(time + 4.0)));
    float d4 = length(s - vec2(cos(time + 6.0), sin(time + 6.0)));

    vec2 minDist = vec2(d1, d2);
    minDist = min(minDist, vec2(d3, d4));

    float minDistValue = min(minDist.x, minDist.y);

    vec3 color = vec3(0.0);

    if (minDist.x < minDist.y) {
        color = vec3(1.0, 0.0, 0.0);
    } else {
        color = vec3(0.0, 1.0, 0.0);
    }

    color = smoothstep(0.0, 0.05, minDistValue) * color;

    fragColor = vec4(color, 1.0);
}