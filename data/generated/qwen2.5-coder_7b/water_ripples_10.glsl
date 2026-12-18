out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y coordinate

    // Water surface displacement
    float waterHeight = sin(uv.x * 10.0 + iTime * 2.0) * 0.05;
    uv.y += waterHeight;

    // Drop effect
    float dropEffect = 0.0;
    float dropSize = 0.05;
    float dropSpeed = 1.0;
    for (float x = -dropSize; x <= dropSize; x += dropSize) {
        for (float y = -dropSize; y <= dropSize; y += dropSize) {
            vec2 dropPos = uv + vec2(x, y) * dropSize;
            float dropDist = length(dropPos - vec2(0.5, 0.5));
            if (dropDist < dropSize) {
                dropEffect += smoothstep(dropSize, dropSize * 0.8, dropDist) * (1.0 - dropDist / dropSize);
            }
        }
    }
    dropEffect *= sin(iTime * dropSpeed) * 0.5 + 0.5;

    // Water color
    vec3 waterColor = vec3(0.0, 0.0, 1.0) * (1.0 - dropEffect) + vec3(0.0, 0.5, 1.0) * dropEffect;

    // Final color
    fragColor = vec4(waterColor, 1.0);
}