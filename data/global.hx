import openfl.Lib;
import openfl.display.BitmapData;
import openfl.Assets;

function preStateSwitch() {
    Main.framerateSprite.codenameBuildField.text = 'AtmosTestBuild';
}
function new() {
    FlxG.mouse.useSystemCursor = false;
    FlxG.mouse.load(Paths.image("cursor"));
    Framerate.codenameBuildField.visible = false;
}

function destroy() {
    FlxG.mouse.useSystemCursor = true;
    FlxG.mouse.unload();
}
