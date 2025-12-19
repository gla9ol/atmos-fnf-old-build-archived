function onEvent(event) {
  if(event.event.name == "Rtx lightning")
  {
  var char = strumLines.members[event.event.params[0]].characters[0];

var raw1:String = event.event.params[1];
var msk:Array<Float> = raw1.split(",").map(s -> Std.parseFloat(s));

var raw2:String = event.event.params[2];
var sat:Array<Float> = raw2.split(",").map(s -> Std.parseFloat(s));

var raw3:String = event.event.params[3];
var lght:Array<Float> = raw3.split(",").map(s -> Std.parseFloat(s));

var angl = event.event.params[4];

var lghtsz = event.event.params[5];

var numly = event.event.params[6];

var lysep = event.event.params[7];

char.shader = new CustomShader("RTXLighting");

    char.shader.overlayColor = [msk[0], msk[1], msk[2], msk[3]];
    char.shader.satinColor = [sat[0],sat[1],sat[2],sat[3]]; 
    char.shader.innerShadowColor = [lght[0],lght[1],lght[2],lght[3]]; 
    char.shader.innerShadowAngle = (angl -90) * Math.PI / 180; 
    char.shader.innerShadowDistance = lghtsz; 
    char.shader.layernumbers = numly;
    char.shader.layerseparation = lysep; 
  }}