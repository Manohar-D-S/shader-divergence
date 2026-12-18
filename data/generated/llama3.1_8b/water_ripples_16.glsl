void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    float dist = length(uv - center);
    float amp = 0.1;
    float freq = 10.0;
    float speed = 1.0;
    float time = iTime * speed;
    float ripple = sin((dist * freq) + time) * amp;
    vec3 col = vec3(ripple);
    fragColor = vec4(col,1.0);
}