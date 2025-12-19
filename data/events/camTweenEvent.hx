import flixel.tweens.FlxEase;

public static var eases:Map<String, EaseFunction> = [
	"quadin" => FlxEase.quadIn,
	"quadout" => FlxEase.quadOut,
	"quadinout" => FlxEase.quadInOut,
	"cubein" => FlxEase.cubeIn,
	"cubeout" => FlxEase.cubeOut,
	"cubeinout" => FlxEase.cubeInOut,
	"quartin" => FlxEase.quartIn,
	"quartout" => FlxEase.quartOut,
	"quartinout" => FlxEase.quartInOut,
	"quintin" => FlxEase.quintIn,
	"quintout" => FlxEase.quintOut,
	"quintinout" => FlxEase.quintInOut,
	"expoin" => FlxEase.expoIn,
	"expoout" => FlxEase.expoOut,
	"expoinout" => FlxEase.expoInOut,
	"sinein" => FlxEase.sineIn,
	"sineout" => FlxEase.sineOut,
	"sineinout" => FlxEase.sineInOut,
	"circin" => FlxEase.circIn,
	"circout" => FlxEase.circOut,
	"circinout" => FlxEase.circInOut,
	"smoothstepin" => FlxEase.smoothStepIn,
	"smoothstepout" => FlxEase.smoothStepOut,
	"smoothstepinout" => FlxEase.smoothStepInOut,
	"smootherstepin" => FlxEase.smootherStepIn,
	"smootherstepout" => FlxEase.smootherStepOut,
	"smootherstepinout" => FlxEase.smootherStepInOut,
	"backin" => FlxEase.backIn,
	"backout" => FlxEase.backOut,
	"backinout" => FlxEase.backInOut,
	"bouncein" => FlxEase.bounceIn,
	"bounceout" => FlxEase.bounceOut,
	"bounceinout" => FlxEase.bounceInOut,
	"elasticin" => FlxEase.elasticIn,
	"elasticout" => FlxEase.elasticOut,
	"elasticinout" => FlxEase.elasticInOut,
	"linear" => FlxEase.linear
];

function onEvent(e)
{
	switch (e.event.name)
	{
		case 'camTweenEvent':
			if (e.event.params[0] == '')
			{
				allowCameraMoving = true;
				return;
			}
			
			allowCameraMoving = false;
			var coords = e.event.params[0].split(',');
			var timing = e.event.params[1].split(',');
			
			if (e.event.params[1] == '' && coords.length >= 2)
			{
				var x = Std.parseFloat(coords[0]);
				var y = Std.parseFloat(coords[1]);
				camFollow.x = x;
				camFollow.y = y;
				
				if (coords.length == 3)
				{
					var zoom = Std.parseFloat(coords[2]);
					FlxG.camera.zoom = zoom;
					defaultCamZoom = zoom;
				}
				return;
			}
			
			if (coords.length == 1 && timing.length == 2)
			{
				var zoom = Std.parseFloat(coords[0]);
				var time = Std.parseFloat(timing[0]);
				var easingMethod = getEase(timing[1]);
				
				if (easingMethod == null)
				{
					trace('Invalid easing method: ' + timing[1]);
					return;
				}
				
				FlxTween.tween(FlxG.camera, {zoom: zoom}, time,
					{
						ease: easingMethod,
						onUpdate: function (_) {
							defaultCamZoom = FlxG.camera.zoom;
						},
						onComplete: function(tween:FlxTween) {
							defaultCamZoom = FlxG.camera.zoom;
						}
					});
					
				return;
			}
			
			if ((coords.length == 2 || coords.length == 3) && timing.length == 2)
			{
				var x = Std.parseFloat(coords[0]);
				var y = Std.parseFloat(coords[1]);
				var time = Std.parseFloat(timing[0]);
				var easingMethod = getEase(timing[1]);
				
				if (easingMethod == null)
				{
					trace('Invalid easing method: ' + timing[1]);
					return;
				}
				
				FlxTween.tween(camFollow, {x: x, y: y}, time, {ease: easingMethod});
				
				if (coords.length == 3)
				{
					var zoom = Std.parseFloat(coords[2]);
					
					FlxTween.tween(FlxG.camera, {zoom: zoom}, time,
						{
							ease: easingMethod,
							onUpdate: function (_) {
								defaultCamZoom = FlxG.camera.zoom;
							},
							onComplete: function(tween:FlxTween) {
								defaultCamZoom = FlxG.camera.zoom;
							}
						});
				}
			}
			else
			{
				trace('Invalid input for camTween event.');
			}
	}
}

public static function getEase(name:String)
{
	if (name == null) 
	{
		return FlxEase.linear;
	}
	
	return eases[name.toLowerCase()] ?? FlxEase.linear;
}