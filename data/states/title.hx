package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;

#if MODS_ALLOWED
import sys.io.File;
import sys.FileSystem;
#end

import openfl.utils.Assets;
import lime.utils.Assets as LimeAssets;
import lime.utils.AssetLibrary;
import lime.utils.AssetManifest;

import haxe.io.Path;

import states.PlayState;
import options.OptionsState;
import options.GraphicsSettingsSubState;

#if !flash 
import flixel.addons.display.FlxRuntimeShader;
import openfl.filters.ShaderFilter;
#end

#if SScript
import tea.SScript;
#end

#if DISCORD_ALLOWED
import utilities.Discord.DiscordClient;
#end

#if desktop
import sys.thread.Thread;
#end

import objects.Alphabet;
import objects.BGSprite;

import states.menus.*;

using StringTools;
using utilities.CoolUtil;

class AtmosTitleState extends MusicBeatState
{
    var bg:FlxSprite;
    var pressText:FlxText;
    var transitioning:Bool = false;

    override function create()
    {
        super.create();

        // Load the background image
        // Assuming the mod name is handled in Paths, adjust if needed
        bg = new FlxSprite(0, 0).loadGraphic(Paths.image('menus/AtmosMenu'));
        bg.screenCenter();
        bg.antialiasing = ClientPrefs.data.antialiasing;
        add(bg);

        // Add the press enter text at the bottom
        pressText = new FlxText(0, FlxG.height - 60, FlxG.width, "Press Enter To Continue", 32);
        pressText.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
        pressText.borderSize = 2;
        pressText.screenCenter(X);
        add(pressText);

        // Optional: Play music or sound if needed, e.g., FlxG.sound.playMusic(Paths.music('freakyMenu'));
    }

    override function update(elapsed:Float)
    {
        super.update(elapsed);

        if (!transitioning && controls.ACCEPT) // When Enter is pressed
        {
            transitioning = true;
            FlxG.sound.play(Paths.sound('confirmMenu'));

            // Animate the background rising up
            FlxTween.tween(bg, {y: -bg.height}, 1, {
                ease: FlxEase.quadInOut,
                onComplete: function(twn:FlxTween)
                {
                    // Transition to the next state, assuming MainMenuState
                    FlxG.switchState(new MainMenuState());
                }
            });

            // Optional: Fade out the text
            FlxTween.tween(pressText, {alpha: 0}, 0.5, {ease: FlxEase.quadOut});
        }
    }
}