var pitchValue:Float = 1.25; // default pitch
var pitchStep:Float = 0.05;  // how much to change per press

function onUpdate(elapsed:Float)
{
    // Speed up (O)
    if (FlxG.keys.justPressed.O)
    {
        pitchValue += pitchStep;
        updatePitch();
    }

    // Slow down (I)
    if (FlxG.keys.justPressed.I)
    {
        pitchValue -= pitchStep;
        if (pitchValue < 0.1) pitchValue = 0.1; // prevent negative or zero speed
        updatePitch();
    }
}

function updatePitch():Void
{
    inst.pitch = pitchValue;
    vocals.pitch = pitchValue;
    trace("Pitch set to: " + pitchValue);
}
