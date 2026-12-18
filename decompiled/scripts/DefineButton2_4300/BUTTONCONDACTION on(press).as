on(press){
   _root.playSoundOnce("menu","menu-press");
   _root.charSelect[1] = 13;
   portraitHighlight._x = -295 + (_root.charSelect[1] - 2) * 49;
   _root.displayStory(_root.charSelect[1]);
}
