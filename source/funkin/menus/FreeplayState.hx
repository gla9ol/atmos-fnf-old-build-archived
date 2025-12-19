package funkin.menus;

import flixel.FlxState;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;

class FreeplayState extends FlxState
{
    public var bg:FlxSprite;
    public var songText:FlxText;
    public var isSelecting:Bool = false;

    override public function create()
    {
        super.create();

        // фоновый спрайт
        bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.fromRGB(30, 30, 30));
        add(bg);

        // текст песни
        songText = new FlxText(0, 200, FlxG.width, "Song Name", 36);
        songText.alignment = "center";
        songText.setBorderStyle(FlxText.BORDER_OUTLINE, FlxColor.BLACK, 2);
        add(songText);
    }

    override public function update(elapsed:Float)
    {
        super.update(elapsed);

        if (!isSelecting)
        {
            if (FlxG.keys.justPressed.ENTER)
            {
                onSongSelected();
            }
        }
    }

    // 🔥 ЭФФЕКТ ВЫБОРА ПЕСНИ
    public function onSongSelected()
    {
        isSelecting = true;

        // 1. Текст падает вниз
        FlxTween.tween(songText, { y: songText.y + 150 }, 0.7, { ease: FlxEase.quadOut });

        // 2. Фон медленно темнеет до черного
        FlxTween.color(bg, 1.2, bg.color, FlxColor.BLACK);

        // 3. Через секунду — переход (можешь заменить)
        FlxTween.delayedCall(1.3, function(){
            // TODO: переход в игру
            trace("song selected!");
        });
    }
}
