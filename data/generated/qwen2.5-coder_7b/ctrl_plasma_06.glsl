void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float time = iTime * 0.5;

    // Distortion factor
    float dist = 0.0;

    // Rainbow colors
    vec3 colors[7];
    colors[0] = vec3(1.0, 0.0, 0.0); // Red
    colors[1] = vec3(1.0, 0.5, 0.0); // Orange
    colors[2] = vec3(1.0, 1.0, 0.0); // Yellow
    colors[3] = vec3(0.0, 1.0, 0.0); // Green
    colors[4] = vec3(0.0, 0.0, 1.0); // Blue
    colors[5] = vec3(0.5, 0.0, 1.0); // Indigo
    colors[6] = vec3(1.0, 0.0, 1.0); // Violet

    // Calculate the color
    vec3 color = vec3(0.0);

    for (int i = 0; i < 7; i++)
    {
        float angle = float(i) * 2.0 * PI / 7.0;
        float radius = 0.5 + 0.2 * sin(time + angle);
        vec2 offset = vec2(cos(angle), sin(angle)) * radius;
        vec2 pos = uv + offset;
        pos = pos * 2.0 - 1.0;
        pos.x *= iResolution.x / iResolution.y;

        dist = length(pos);
        float intensity = smoothstep(0.0, 0.1, dist);
        color += colors[i] * intensity;
    }

    // Apply a slight blur
    vec2 blurSize = vec2(1.0 / iResolution.x, 1.0 / iResolution.y);
    vec3 blur = vec3(0.0);
    blur += texture2D(iChannel0, uv + vec2(-blurSize.x, -blurSize.y)).rgb;
    blur += texture2D(iChannel0, uv + vec2(blurSize.x, -blurSize.y)).rgb;
    blur += texture2D(iChannel0, uv + vec2(-blurSize.x, blurSize.y)).rgb;
    blur += texture2D(iChannel0, uv + vec2(blurSize.x, blurSize.y)).rgb;
    blur += texture2D(iChannel0, uv).rgb;
    blur /= 5.0;

    // Output the final color
    fragColor = vec4(blur, 1.0);
}