void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    vec2 offset = uv - center;
    float radius = length(offset);
    float angle = atan(offset.y, offset.x);
    float speed = sin(iTime * 0.1);
    float distortion = sin(speed * radius);
    float color = sin(speed * angle);
    vec3 col = vec3(color, color, color) * (1.0 + distortion);
    col = mix(col, vec3(0.0, 0.0, 0.0), step(0.5, radius));
    col = mix(col, vec3(1.0, 1.0, 1.0), step(0.7, radius));
    fragColor = vec4(col, 1.0);
}