void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Film Grain
    float grain = fract(sin(dot(uv, vec2(12.9898, 78.233))) * 43758.5453);
    grain = mix(0.0, grain, 0.05);
    col += grain;

    // Chromatic Aberration
    vec2 uvR = uv + vec2(0.0005, 0.0);
    vec2 uvG = uv;
    vec2 uvB = uv - vec2(0.0005, 0.0);
    vec3 colR = texture(iChannel0, uvR).rgb;
    vec3 colG = texture(iChannel0, uvG).rgb;
    vec3 colB = texture(iChannel0, uvB).rgb;
    col = mix(colR, colG, 0.5);
    col = mix(col, colB, 0.5);

    // Output to screen
    fragColor = vec4(col, 1.0);
}