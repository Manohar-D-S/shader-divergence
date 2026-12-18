void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalize pixel coordinates to [0, 1]
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale and center the coordinates
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio
    
    // Time-based rotation
    float angle = iTime * 0.5;
    uv = mat2(cos(angle), -sin(angle), sin(angle), cos(angle)) * uv;
    
    // Calculate distance from the center
    float dist = length(uv);
    
    // Calculate the number of sides for the polygon
    float sides = 6.0 + sin(iTime * 0.5) * 4.0; // Varying number of sides
    
    // Calculate the angle of the polygon
    float polygonAngle = atan(uv.y, uv.x);
    float segmentAngle = 2.0 * PI / sides;
    float segment = floor(polygonAngle / segmentAngle) * segmentAngle;
    
    // Calculate the distance to the nearest segment
    float segmentDist = abs(polygonAngle - segment);
    segmentDist = min(segmentDist, PI - segmentDist);
    
    // Calculate the thickness of the polygon
    float thickness = 0.05;
    float opacity = smoothstep(thickness - 0.01, thickness + 0.01, segmentDist);
    
    // Set the color
    vec3 color = vec3(1.0, 0.0, 0.0); // Red color
    
    // Apply opacity
    fragColor = vec4(color, opacity);
}