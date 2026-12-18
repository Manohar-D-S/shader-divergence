// Shadertoy
// Raymarched rotating cube with soft shadows

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Rotate the cube
    uv = uv * 2.0 - 1.0; // move to center
    uv.x *= iTime; // rotate horizontally
    uv.y *= iTime; // rotate vertically

    // Raymarch parameters
    float marchDepth = 128.0;
    float marchStep = 0.01;
    float marchFade = 0.98;

    // Raymarch variables
    vec3 ray = vec3(uv, 1.0);
    vec3 cam = vec3(0.0, 0.0, 1.0);
    vec3 dir = normalize(ray - cam);

    // Soft shadows
    float shadow = 0.0;
    for (int i = 0; i < marchDepth; i++) {
        // Raymarch
        float dist = length(ray - cam);
        if (dist < 0.1) {
            // Hit something
            shadow += 0.1;
            break;
        }

        // March
        ray += dir * marchStep;
        marchStep *= marchFade;
    }

    // Color
    vec3 col = vec3(0.0);
    if (shadow > 0.0) {
        col = vec3(1.0 - shadow);
    } else {
        col = vec3(1.0);
    }

    // Output
    fragColor = vec4(col, 1.0);
}