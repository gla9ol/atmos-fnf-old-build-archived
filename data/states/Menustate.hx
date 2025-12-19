//вы все сасали

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.group.FlxGroup;
import flixel.text.FlxText;
import flixel.text.FlxTextAlign;
import flixel.text.FlxTextBorderStyle;
import flixel.ui.FlxButton;
import flixel.util.FlxColor;

function create(){

    var bg = new FlxSprite(0, 0).loadGraphic(Paths.image("image-for-gradient-for-for"));
    bg.scale.x = bg.scale.y = 3;
    add(bg);

    var buttonLabels = ["Play", "Freeplay", "Options", "Exit"];

    for (i in 0...buttonLabels.length)
        {
            var btn = new FlxButton(0, 0, buttonLabels[i], function() onButtonPress(buttonLabels[i]));
            
            btn.scale.set(0.6, 0.6);
            
            btn.x = FlxG.width - btn.width * 1.2;
            btn.y = 150 + i * 80;
            
            btn.label.setFormat(Paths.font("vcr.ttf"), 24, FlxColor.WHITE, FlxTextAlign.CENTER, FlxTextBorderStyle.OUTLINE_FAST, FlxColor.BLACK );
            btn.label.borderStyle = OUTLINE;
            btn.label.borderColor = FlxColor.BLACK;
            
            add(btn);
            buttons.push(btn);
    }
}

function onButtonPress(name:String)
    {
        switch (name)
        {
            case "Play": FlxG.switchState(new StoryMenuState());
            case "Freeplay": FlxG.switchState(new FreeplayState());
            case "Options": FlxG.switchState(new OptionsState());
            case "Exit": FlxG.close();
        }
    }
