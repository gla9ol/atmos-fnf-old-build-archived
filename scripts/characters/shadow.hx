// Длинная тень-проекция под персонажем

var shadow:FlxSprite;

function onCreate()
{
    // Создаём спрайт тени как копию персонажа
    shadow = new FlxSprite(character.x, character.y);

    // Грузим тот же спрайт, что и у персонажа
    shadow.frames = character.frames;
    shadow.animation.copyFrom(character.animation);

    // Тень всегда чёрная с прозрачностью
    shadow.color = 0xFF000000;
    shadow.alpha = 0.35;

    // Растягиваем тень по горизонтали
    shadow.scale.set(1.4, 0.25);

    // Немного наклона для реализма
    shadow.angle = 10;

    shadow.antialiasing = true;

    // Тень должна быть позади персонажа
    shadow.zIndex = character.zIndex - 1;

    // Добавляем тень в сцену
    add(shadow);
}

function onUpdate(elapsed:Float)
{
    // Положение под персонажем
    shadow.x = character.x;
    shadow.y = character.y + character.height - 15;

    // Проигрываем ту же анимацию, что у персонажа
    shadow.animation.curAnim.curFrame = character.animation.curAnim.curFrame;

    // Если персонаж прыгает — тень немного уменьшается
    var scale = 1 - (character.velocity.y * 0.003);
    scale = Math.max(0.8, Math.min(scale, 1.4));

    shadow.scale.set(scale * 1.4, scale * 0.25);

    shadow.updateHitbox();
}
