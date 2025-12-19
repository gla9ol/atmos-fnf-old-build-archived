// In PlayState.hx

// Add this variable somewhere at the top of the class:
var speedMultiplier:Float = 1.0;

// Inside update(elapsed:Float):
override public function update(elapsed:Float)
{
    super.update(elapsed);

    // Increase speed (>) key
    if (FlxG.keys.justPressed.PERIOD) {
        speedMultiplier += 0.1;
        updateSpeed();
    }

    // Decrease speed (<) key
    if (FlxG.keys.justPressed.COMMA) {
        speedMultiplier = Math.max(0.1, speedMultiplier - 0.1);
        updateSpeed();
    }
}

// Make a helper function anywhere in the class:
function updateSpeed():Void
{
    // Change game update speed
    FlxG.timeScale = speedMultiplier;

    // Change song/audio playback speed
    playbackRate = speedMultiplier;

    // Force Conductor to recalc timing
    Conductor.songPosition = Conductor.songPosition;

    trace('Speed: x' + Std.string(Math.round(speedMultiplier * 10) / 10));
}
