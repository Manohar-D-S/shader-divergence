void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for pulsing effect
    float t = iTime * 0.1;

    // Sine wave frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Calculate sine wave value
    float sinVal = sin(freq * uv.x + t);

    // Plasma field calculation
    float plasma = sinVal * amp;

    // Add some noise to the plasma field
    plasma += sin(sinVal * 10.0 + t) * 0.1;

    // Color calculation
    vec3 col = vec3(plasma);

    // Output the final color
    fragColor = vec4(col, 1.0);
}