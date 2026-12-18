void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    vec2 offset = vec2(sin(iTime), cos(iTime));
    vec2 pos = center + offset;

    float angle = atan(pos.y - center.y, pos.x - center.x);
    float r = length(pos - center);
    float hexSize = 0.1;
    float hexSpacing = 0.2;

    float hexAngle = 30.0 * radians;
    float hexIndex = floor((angle + hexAngle/2.0) / hexAngle);
    float hexRadius = hexSize + hexSpacing * hexIndex;

    vec3 col = vec3(0.0);
    if (r < hexRadius) {
        col = vec3(1.0);
    }

    fragColor = vec4(col, 1.0);
}