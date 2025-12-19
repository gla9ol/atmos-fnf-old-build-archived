import funkin.backend.utils.DiscordUtil;

function onGameOver() {
    DiscordUtil.changePresence(
        "Game Over",
        PlayState.SONG.meta.displayName + " (" + PlayState.difficulty + ")",
        "iconAT" // твоя иконка
    );
}

function onDiscordPresenceUpdate(e) {
    var data = e.presence;

    if (data.button1Label == null)
        data.button1Label = "AtmosDiscord";
    if (data.button1Url == null)
        data.button1Url = "https://discord.gg/hxMwxcm8YM";
}

function onPlayStateUpdate() {
    DiscordUtil.changeSongPresence(
        PlayState.instance.detailsText,
        (PlayState.instance.paused ? "Paused - " : "") + PlayState.SONG.meta.displayName + " (" + PlayState.difficulty + ")",
        PlayState.instance.inst,
        "iconAT" // иконка во время игры
    );
}

function onMenuLoaded(name:String) {
    // Name is either "Main Menu", "Freeplay", "Title Screen", "Options Menu", "Credits Menu", "Beta Warning", "Update Available Screen", "Update Screen"
    DiscordUtil.changePresenceSince(
        "In the Menus",
        null,
        "iconAT" // иконка в меню
    );
}

function onEditorTreeLoaded(name:String) {
    switch(name) {
        case "Character Editor":
            DiscordUtil.changePresenceSince("Making a Character", null, "iconAT");
        case "Chart Editor":
            DiscordUtil.changePresenceSince("Making a Chart", null, "iconAT");
        case "Stage Editor":
            DiscordUtil.changePresenceSince("Making a Stage", null, "iconAT");
    }
}

function onEditorLoaded(name:String, editingThing:String) {
    switch(name) {
        case "Character Editor":
            DiscordUtil.changePresenceSince("Editing a Character", editingThing, "iconAT");
        case "Chart Editor":
            DiscordUtil.changePresenceSince("Editing a Chart", editingThing, "iconAT");
        case "Stage Editor":
            DiscordUtil.changePresenceSince("Editing a Stage", editingThing, "iconAT");
    }
}
