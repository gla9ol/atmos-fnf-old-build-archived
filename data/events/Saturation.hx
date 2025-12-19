import flixel.FlxG;
import flixel.FlxSprite;
import openfl.display.Shader;
import openfl.filters.ShaderFilter;

// Custom shader class for saturation effect
class SaturationShader extends Shader {
    @:glFragmentSource("
        #pragma header
        vec2 uv = openfl_TextureCoordv.xy;
        vec2 fragCoord = openfl_TextureCoordv*openfl_TextureSize;
        uniform float iTime;
        uniform float sat;
        #define mainImage main
        void main()
        {
            vec2 uv = fragCoord.xy / openfl_TextureSize.xy;
            vec3 col = flixel_texture2D(bitmap, uv).xyz;
            
            // positive = more saturation
            // negative = less saturation
            // 0.0 = unchanged
            // -1.0 = grayscale
            // < -1.0 = color inversion
            
            float average = (col.x + col.y + col.z) / 3.0;
            float xd = average - col.x;
            float yd = average - col.y;
            float zd = average - col.z;
            col = mix(vec3(average), col, sat);
            
            gl_FragColor = vec4(col, flixel_texture2D(bitmap, uv).w);
        }
    ")
    public function new() {
        super();
        this.data.iTime.value = [0.0];
        this.data.sat.value = [1.0]; // Default saturation (unchanged)
    }

    public function update(elapsed:Float):Void {
        this.data.iTime.value[0] += elapsed; // Update time for potential animation
    }

    public function setSaturation(value:Float):Void {
        this.data.sat.value = [value];
    }
}

// Custom event class for toggling the saturation shader
class SaturationShaderEvent {
    public static var shader:SaturationShader = null;
    public static var filter:ShaderFilter = null;

    public static function init():Void {
        if (shader == null) {
            shader = new SaturationShader();
            filter = new ShaderFilter(shader);
        }
    }

    public static function onEvent(event:Dynamic):Void {
        init(); // Ensure shader is initialized

        var enable:Bool = Std.parseInt(event.value1) == 1; // Value1: 1 to enable, 0 to disable
        var saturation:Float = Std.parseFloat(event.value2); // Value2: Saturation value

        if (enable) {
            // Apply shader to camGame
            shader.setSaturation(saturation);
            if (FlxG.cameras.list.contains(FlxG.camera)) {
                if (!FlxG.camera.filters.contains(filter)) {
                    FlxG.camera.filters = FlxG.camera.filters.concat([filter]);
                }
            }
        } else {
            // Remove shader from camGame
            if (FlxG.cameras.list.contains(FlxG.camera)) {
                FlxG.camera.filters = FlxG.camera.filters.filter(f -> f != filter);
            }
        }
    }

    public static function update(elapsed:Float):Void {
        if (shader != null) {
            shader.update(elapsed); // Update shader time
        }
    }
}