#pragma header
    
uniform vec4 outlineColor;
uniform float thickness;
uniform float iTime;
    
void main() {
    vec2 uv = openfl_TextureCoordv;
    vec4 color = flixel_texture2D(bitmap, uv);
    
    if (color.a < 0.1) {
        vec2 texelSize = 1.0 / openfl_TextureSize;
        float outline = 0.0;
        
        float steps = 8.0;
        float segment = floor(iTime * 30.0) / steps;
        float j = sin(segment + uv.x * 50.0) * cos(segment + uv.y * 60.0) * 0.002;
        vec2 jitter = vec2(j);
        
        float r = thickness;
        float r2 = r * r;
        
        for(float x = -r; x <= r; x++) {
            float x2 = x * x;
            if (x2 > r2) continue;
            float maxY = sqrt(r2 - x2);
            
            for(float y = -maxY; y <= maxY; y++) {
                if (x == 0.0 && y == 0.0) continue;
                
                vec2 offset = vec2(x, y) * texelSize + jitter;
                vec4 neighbor = flixel_texture2D(bitmap, uv + offset);
                
                if (neighbor.a > 0.1) {
                    outline = 1.0;
                    break;
                }
            }
            if (outline > 0.0) break;
        }
            
        if (outline > 0.0) {
            gl_FragColor = outlineColor;
        } else {
            gl_FragColor = vec4(0.0);
        }
    } else {
        gl_FragColor = color;
    }
}