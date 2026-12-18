void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Input variables
    vec2 uv = fragCoord.xy / iResolution.xy;
    float time = iTime;

    // Film Grain
    vec2 grainUV = uv * 100.0 + time * 0.5;
    vec3 grain = fract(sin(grainUV.x * 12.9898 + grainUV.y * 78.233) * 43758.5453);
    grain = mix(vec3(0.0), grain, 0.05);

    // Chromatic Aberration
    vec2 aberration = vec2(0.0);
    aberration.x = sin(time * 0.5) * 0.01;
    aberration.y = cos(time * 0.5) * 0.01;
    vec3 color = vec3(0.0);

    color.r = texture(iChannel0, uv + aberration).r;
    color.g = texture(iChannel0, uv).g;
    color.b = texture(iChannel0, uv - aberration).b;

    // Combine Film Grain and Chromatic Aberration
    fragColor = vec4(color + grain, 1.0);
}