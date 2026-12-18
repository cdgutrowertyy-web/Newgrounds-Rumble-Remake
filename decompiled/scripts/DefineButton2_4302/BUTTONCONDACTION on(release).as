on(release){
   _root.playSoundOnce("menu","shotgun");
   goAhead = true;
   _root.playMode = 1;
   _root.levelID = 0;
   _root.teamSelect[1] = 1;
   gotoAndPlay(51);
}
