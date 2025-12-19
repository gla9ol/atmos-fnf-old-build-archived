function onEvent(e)
{
    if(e.event.name == 'Set Cam Pos') {
        var split:Array<String> = e.event.params[0].split(',');
        var xPos:Float = Std.parseFloat(split[0].trim());
        var yPos:Float = Std.parseFloat(split[1].trim());
        if (Math.isNaN(xPos)) xPos = 0;
        if (Math.isNaN(yPos)) yPos = 0;
        switch (e.event.params[1])
        {
            case 'bf' | 'boyfriend':
                stage.characterPoses["boyfriend"].camxoffset = xPos;
                stage.characterPoses["boyfriend"].camyoffset = yPos;
            case 'gf' | 'girlfriend':
                stage.characterPoses["girlfriend"].camxoffset = xPos;
                stage.characterPoses["girlfriend"].camyoffset = yPos;
            case 'dad' | 'opponent':
                stage.characterPoses["dad"].camxoffset = xPos;
                stage.characterPoses["dad"].camyoffset = yPos;
        }
    }
}