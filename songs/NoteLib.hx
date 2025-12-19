function onNoteCreation(note)
{
    switch(SONG.meta.name)
    {
        case "Atmos": // change to your song and noteskin
            note.noteSprite = "game/notes/default";
        case "Every Marvin Needs His Own Jeffy":
            note.noteSprite = "game/notes/EMNHOJ";
    }
}

function onStrumCreation(note)
{
   switch(SONG.meta.name)
    {
        case "Atmos":
            note.sprite = "game/notes/default";
        case "Every Marvin Needs His Own Jeffy":
            note.sprite = "game/notes/EMNHOJ";
    }
}