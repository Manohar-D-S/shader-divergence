void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime*0.1;

    // Flame parameters
    float freq = 10.0;
    float amp = 0.5;
    float speed = 0.5;

    // Calculate flame position
    float x = uv.x + sin((uv.y + t*speed)*freq)*amp;
    float y = uv.y + cos((uv.x + t*speed)*freq)*amp;

    // Calculate flame color
    vec3 col = vec3(1.0, 0.9, 0.8);
    col *= 0.5 + 0.5*sin((x + y + t*speed)*freq);

    // Output the final color
    fragColor = vec4(col, 1.0);
}