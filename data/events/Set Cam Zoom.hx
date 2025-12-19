function onEvent(e)
{
    if(e.event.name == 'Set Cam Zoom') {
        defaultCamZoom = Std.parseFloat(e.event.params[0]);
    }
}