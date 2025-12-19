function onEvent(e) // Taken from nightmare vision
{
    if(e.event.name == 'Camera Zoom') {
        FlxTween.cancelTweensOf(FlxG.camera, ['zoom']);

        var val1:Float = Std.parseFloat(e.event.params[0]);
        if (Math.isNaN(val1)) val1 = 1;
        
        var targetZoom = defaultCamZoom * val1;
        if (e.event.params[1] != '')
        {
            var split = e.event.params[1].split(',');
            var duration:Float = 0;
            var leEase:String = 'linear';
            if (split[0] != null) duration = Std.parseFloat(split[0].trim());
            if (split[1] != null) leEase = split[1].trim();
            if (Math.isNaN(duration)) duration = 0;
            
            if (duration > 0)
            {
                FlxTween.tween(FlxG.camera, {zoom: targetZoom}, duration, {ease: FlxEase.circOut});
            }
            else
            {
                FlxG.camera.zoom = targetZoom;
            }
        }
        defaultCamZoom = targetZoom;
    }
}