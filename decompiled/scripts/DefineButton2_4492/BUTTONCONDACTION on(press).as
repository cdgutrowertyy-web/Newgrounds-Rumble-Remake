on(press){
   _root.playSoundOnce("menu","menu-press");
   _root.charSelect[1] = 1;
   portraitHighlight._x = -292.9 + 54 * (_root.charSelect[1] - 1);
   _root.displayStory(_root.charSelect[1]);
   recordChar.text = _root.preserveData.survivalRecords[1];
}
