function postCreate() {

    forceCenterX = true; // disable the code that centers the menu buttons.
    for (i=>button in menuItems.members) {
        //button.x += Math.sin(i) * 300; // move buttons
    }

	FlxTween.tween(window, {opacity: 1}, 0.7, {ease: FlxEase.expoIn});

	//asssssssssdffd
}