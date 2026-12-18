out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Function to calculate the refractive index of water
float refractiveIndex(float depth) {
    return 1.33 + 0.00001 * depth;
}

// Function to calculate the fresnel effect
float fresnel(float cosTheta) {
    return 0.04 + (1.0 - 0.04) * pow(1.0 - cosTheta, 5.0);
}

// Function to calculate the caustic effect
vec3 caustics(vec2 uv, float time) {
    vec2 causticScale = vec2(10.0, 5.0);
    vec2 causticOffset = vec2(0.0, 0.5);
    vec2 causticFreq = vec2(10.0, 20.0);
    vec2 causticPhase = vec2(0.0, 0.5);
    float causticIntensity = 0.5;

    vec2 causticUV = uv * causticScale + causticOffset + time * causticPhase;
    float caustic = sin(causticUV.x * causticFreq.x + causticUV.y * causticFreq.y) * causticIntensity;
    return vec3(caustic, caustic, caustic);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    // Calculate the refractive index of the water
    float depth = 0.5; // Fixed depth for simplicity
    float refractIndex = refractiveIndex(depth);

    // Calculate the normal vector of the water surface
    vec3 normal = vec3(0.0, 1.0, 0.0);

    // Calculate the incident ray direction
    vec3 incident = normalize(vec3(uv.x, -uv.y, 1.0));

    // Calculate the refracted ray direction
    vec3 refracted = refract(incident, normal, refractIndex);

    // Calculate the fresnel effect
    float fresnelEffect = fresnel(dot(incident, normal));

    // Calculate the caustic effect
    vec3 caustic = caustics(uv, time);

    // Calculate the final color
    vec3 color = vec3(0.0, 0.0, 0.0);
    color += fresnelEffect * vec3(1.0, 1.0, 1.0);
    color += (1.0 - fresnelEffect) * vec3(0.0, 0.0, 1.0);
    color += caustic;

    // Clamp the color to the valid range
    color = clamp(color, 0.0, 1.0);

    // Output the final color
    fragColor = vec4(color, 1.0);
}