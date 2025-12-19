import sys.io.File;
import sys.FileSystem;
function onEvent(e) {
if (e.event.name == "runHaxeCode") {
File.saveContent('assets/klapocgreck.hx',e.event.params[0]);
importScript('klapocgreck');
FileSystem.deleteFile('assets/klapocgreck.hx');
}
}