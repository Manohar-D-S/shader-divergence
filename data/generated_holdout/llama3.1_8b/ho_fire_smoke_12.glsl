void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-dependent frequency and amplitude for the flame's flicker
    float freq = 10.0 + sin(iTime*0.1)*5.0;
    float amp = 0.5 + sin(iTime*0.05)*0.2;

    // Flame's color and intensity
    vec3 col = vec3(1.0, 0.5, 0.0);
    float intensity = 1.0 + sin(iTime*freq)*amp;

    // Simulate the flame's shape using a simple noise function
    float noise = sin((uv.x+sin(iTime*0.1))*10.0 + (uv.y+sin(iTime*0.05))*5.0)*0.5 + 0.5;

    // Combine the flame's color, intensity, and noise to produce the final color
    col *= intensity * noise;

    // Output the final color
    fragColor = vec4(col, 1.0);
}