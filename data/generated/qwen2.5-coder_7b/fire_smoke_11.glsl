out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime; // Time in seconds
uniform vec2 iResolution; // Resolution of the output image

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;

    // Time-based animation
    float t = iTime * 0.5;

    // Smoke effect
    vec2 smokePos = uv * 10.0 + vec2(t, 0.0);
    float smoke = sin(smokePos.x) * cos(smokePos.y) * 0.5 + 0.5;
    smoke = smoothstep(0.4, 0.6, smoke);

    // Ember field
    vec2 emberPos = uv * 10.0 + vec2(t * 0.5, 0.0);
    float ember = sin(emberPos.x) * cos(emberPos.y) * 0.5 + 0.5;
    ember = smoothstep(0.4, 0.6, ember);

    // Combine smoke and ember
    float glow = smoke * ember * 2.0;

    // Color
    vec3 color = vec3(1.0, 0.5, 0.0) * glow;

    // Output the final color
    fragColor = vec4(color, 1.0);
}

void main()
{
    mainImage(fragColor, fragCoord);
}