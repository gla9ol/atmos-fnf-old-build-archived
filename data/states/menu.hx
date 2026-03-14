//pisun
import funkin.backend.MusicBeatGroup;
import funkin.options.OptionsMenu;

var options:FlxSprite;
var atmos:FlxSprite;
var emnhoj:FlxSprite;
var stalking:FlxSprite;
var marvisimo:FlxSprite;

function create(){
    FlxG.mouse.visible = true;
    
    FlxTween.tween(window, {opacity: 1}, 0.7, {ease: FlxEase.expoIn});
    CoolUtil.playMenuSong();

    var bg = new FlxSprite(0, 0).loadGraphic(Paths.image('mainmenu/bg'));
    add(bg);

    options = new FlxSprite(112, 594).loadGraphic(Paths.image('mainmenu/options'));
    add(options);

    atmos = new FlxSprite(384, 420).loadGraphic(Paths.image('mainmenu/Atmos'));
    add(atmos);

    emnhoj = new FlxSprite(725, 459).loadGraphic(Paths.image('mainmenu/Every Marvin Needs His Own Jeffy'));
    add(emnhoj);

    stalking = new FlxSprite(661, 297).loadGraphic(Paths.image('mainmenu/Stalking'));
    add(stalking);

    marvisimo = new FlxSprite(1011, 0).loadGraphic(Paths.image('mainmenu/Marvisimo'));
    add(marvisimo);
}

function update(elapsed){
    if (FlxG.keys.justPressed.ESCAPE) {
        FlxG.switchState(new ModState('boob'));
	}

    if (FlxG.mouse.overlaps(options) && FlxG.mouse.justPressed)
    {
        FlxG.switchState(new OptionsMenu());
    }

    if ((FlxG.mouse.overlaps(atmos) || FlxG.mouse.overlaps(emnhoj) || FlxG.mouse.overlaps(stalking) || FlxG.mouse.overlaps(marvisimo)) && FlxG.mouse.justPressed)
    {
        if (FlxG.mouse.overlaps(atmos)) {
            PlayState.loadSong('Atmos New', 'hard');
        } else if (FlxG.mouse.overlaps(emnhoj)) {
            PlayState.loadSong('Every Marvin Needs His Own Jeffy', 'hard');
        } else if (FlxG.mouse.overlaps(stalking)) {
            PlayState.loadSong('Stalking', 'hard');
        } else if (FlxG.mouse.overlaps(marvisimo)) {
            PlayState.loadSong('Marvisimo', 'hard');
        }
        FlxG.switchState(new PlayState());
        FlxG.mouse.visible = false;
    }
}