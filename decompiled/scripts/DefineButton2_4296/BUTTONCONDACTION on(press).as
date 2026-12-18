on(press){
   if(port7._currentframe < 11)
   {
      _root.playSoundOnce("menu","menu-press");
      _root.charSelect[1] = 7;
      portraitHighlight._x = -291 + (_root.charSelect[1] - 1) * 49;
      _root.displayStory(_root.charSelect[1]);
   }
}
