void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord/iResolution.xy;
    vec2 i = floor(uv);
    vec2 f = fract(uv);

    vec3 col = vec3(0.0);

    if (i.x % 2.0 == 0.0 && i.y % 2.0 == 0.0) {
        col = vec3(0.0);
    } else if (i.x % 2.0 == 0.0) {
        col = vec3(1.0);
    } else if (i.y % 2.0 == 0.0) {
        col = vec3(0.5);
    } else {
        col = vec3(1.0);
    }

    if (f.x < 0.5 && f.y < 0.5) {
        col = vec3(0.0);
    }

    fragColor = vec4(col,1.0);
}