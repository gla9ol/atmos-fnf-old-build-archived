var meme:FlxSprite = null;

function onEvent(e) {
    if (e.event.name != "Fast Fly Up Meme") return;

    var path:String = e.event.params[0];
    var scale:Float = Std.parseFloat(e.event.params[1]);
    var duration:Float = Std.parseFloat(e.event.params[2]);

    // Удаляем старую
    if (meme != null) { meme.kill(); FlxG.state.remove(meme); meme.destroy(); }

    meme = new FlxSprite().loadGraphic(Paths.image(path));
    if (meme.graphic == null) return;

    meme.scrollFactor.set();
    meme.antialiasing = true;
    meme.scale.set(scale, scale);
    meme.updateHitbox();
    meme.alpha = 0;
    meme.x = (FlxG.width - meme.width) / 2;
    meme.y = FlxG.height + 50;  // чуть ниже экрана

    PlayState.instance.add(meme);

    // Резко появляется + мгновенно улетает вверх
    meme.alpha = 1;

    FlxTween.tween(meme, {
        y: -meme.height - 200,
        alpha: 0
    }, duration, {
        ease: FlxEase.quadIn,  // ускорение вниз → резкий взлёт вверх
        onComplete: function(_) {
            meme.kill();
            PlayState.instance.remove(meme);
            meme.destroy();
            meme = null;
        }
    });
}