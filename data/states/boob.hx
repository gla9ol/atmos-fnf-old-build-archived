//pisun
import funkin.backend.MusicBeatGroup;
import funkin.backend.shaders.FunkinShader;
import flixel.tweens.FlxEase;
import openfl.display.BlendMode;
import openfl.filters.ShaderFilter;
import flixel.system.FlxSound;
import flixel.FlxState;

var logo;
var spooky:FlxSprite;
var main:FlxCamera;
var vig:FlxCamera;
var bloom = new CustomShader('bloom');
var outline = new CustomShader('outline');
var wave = new CustomShader('water');
var time:Float = 0.0;
var time2:Float = 0.0;
var pressed = false;

function create(){
    FlxG.mouse.visible = true;
    
    FlxTween.tween(window, {opacity: 1}, 0.7, {ease: FlxEase.expoIn});
    CoolUtil.playMenuSong();

    outline.outlineColor = [0.0, 0.0, 0.0, 1.0];
    outline.thickness = 8;

    FlxTween.num(0, 1, 3, {ease: FlxEase.circInOut}, (val:Float) -> {outline.outlineColor = [val, val, val, 1.0];});

    main = new FlxCamera(0, 0, FlxG.width, FlxG.height);
	main.bgColor = 0x00000000;
	FlxG.cameras.add(main, false);

    vig = new FlxCamera(0, 0, FlxG.width, FlxG.height);
	vig.bgColor = 0x00000000;
	FlxG.cameras.add(vig, false);

    for (i in [main, vig]){
        i.alpha = 0;
        FlxTween.tween(i, {alpha: 1}, 3);
    }
    
    var bg = new FlxSprite(0, 0).loadGraphic(Paths.image('menus/titlescreen/image-for-gradient-for-for'));
    bg.scale.x = bg.scale.y = 2.5;
    bg.screenCenter();
    bg.y = bg.y - 10;
    add(bg);

    var spooky = new FlxSprite();
    spooky.frames = Paths.getSparrowAtlas('menus/titlescreen/spooky');
    spooky.animation.addByPrefix('idle', 'idle', 20, true);
    spooky.animation.play('idle');
    spooky.screenCenter();
    spooky.scale.x = spooky.scale.y = 7.5;
    spooky.blend = BlendMode.SUBTRACT;
    spooky.alpha = 0.5;
    add(spooky);

    logo = new FlxSprite(0, 0).loadGraphic(Paths.image('menus/titlescreen/logo'));
    logo.screenCenter();
    logo.scale.x = logo.scale.y = 0.45;
    logo.shader = outline;
    add(logo);

    vignette = new FlxSprite();
    vignette.loadGraphic(Paths.image('menus/titlescreen/vig'));
    vignette.scale.set(FlxG.width / 2560, FlxG.height / 1440);
    vignette.updateHitbox();
    vignette.screenCenter();
    vignette.alpha = 0.95;
    //vignette.blend = BlendMode.MULTIPLY;
    vignette.cameras = [vig];
    vignette.shader = wave;
    add(vignette);

    for (i in [bg, spooky, logo]){
        i.cameras = [main];
        i.antialiasing = true;
    }

    bloom.Threshold = 0.25;
    bloom.Intensity = 0.7;
    main.addShader(bloom);
}

function postUpdate(elapsed){
    if (pressed) logo.scale.x = logo.scale.y = 0.5;
    time += elapsed * 0.2;
    wave.data.iTime.value = [time];

    time2 += elapsed;
    outline.data.iTime.value = [time2];

    if (FlxG.mouse.overlaps(logo) && !pressed) {
        if (logo.scale.x != 0.5) {
            FlxTween.cancelTweensOf(logo.scale);
            FlxTween.tween(logo.scale, {x: 0.5, y: 0.5}, 0.5, {ease: FlxEase.circOut});
        }
    } else {
        if (logo.scale.x != 0.45) {
            FlxTween.cancelTweensOf(logo.scale);
            FlxTween.tween(logo.scale, {x: 0.45, y: 0.45}, 0.5, {ease: FlxEase.circOut});
        }
    }

    if (FlxG.mouse.overlaps(logo) && FlxG.mouse.justPressed) {
        pressed();
    }
    
    var lerpVal = FlxMath.bound(elapsed * 2.2, 0, 1);
    main.scroll.x = FlxMath.lerp(main.scroll.x, (FlxG.mouse.screenX - (FlxG.width / 2)) * (0.035 * (FlxG.width / 1280)), lerpVal);
    main.scroll.y = FlxMath.lerp(main.scroll.y, (FlxG.mouse.screenY - (FlxG.height / 2)) * (0.035 * (FlxG.height / 1280)), lerpVal);
    //main.angle = FlxMath.lerp(main.angle, ((FlxG.mouse.screenX - (FlxG.width / 2)) / FlxG.width) * 0.5, lerpVal);
}

function pressed(){
    pressed = true;
    FlxG.sound.play(Paths.sound('menu/confirm'));
    vig.flash(FlxColor.WHITE, 0.7);
    FlxTween.tween(window, {opacity: 0}, 0.7, {ease: FlxEase.expoIn});
    new FlxTimer().start(0.7, function(tmr2:FlxTimer) {       
        FlxG.switchState(new MainMenuState());
    });
}