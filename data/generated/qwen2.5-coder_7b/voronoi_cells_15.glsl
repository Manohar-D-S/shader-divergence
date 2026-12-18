void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    vec2 p = uv * 10.0 + time;
    vec2 q = uv * 10.0 - time;

    float noise1 = length(fract(p) - 0.5);
    float noise2 = length(fract(q) - 0.5);

    float dist1 = length(p - uv);
    float dist2 = length(q - uv);

    float minDist = min(dist1, dist2);
    float maxDist = max(dist1, dist2);

    float blend = smoothstep(0.0, 0.1, minDist / maxDist);

    vec3 color1 = vec3(noise1, noise1, noise1);
    vec3 color2 = vec3(noise2, noise2, noise2);

    fragColor = vec4(mix(color1, color2, blend), 1.0);
}