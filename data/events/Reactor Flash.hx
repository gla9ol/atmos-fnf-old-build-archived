function onEvent(e)
{
    if(e.event.name == 'Reactor Flash') {
        if (Options.flashingMenu)
        {
            flashSprite.alpha = 0.3;
            var flashDuration:Float = Std.parseFloat(e.event.params[0]);
            if (Math.isNaN(flashDuration)) flashDuration = 0.5;
            FlxTween.tween(flashSprite, {alpha: 0.0001}, flashDuration);
        }
    }
}