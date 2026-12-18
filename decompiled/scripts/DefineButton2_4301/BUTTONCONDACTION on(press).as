on(press){
   _root.playSoundOnce("menu","menu-press");
   _root.charSelect[1] = 11;
   portraitHighlight._x = -292.5 + (_root.charSelect[1] - 1) * 49;
   _root.displayStory(_root.charSelect[1]);
}
