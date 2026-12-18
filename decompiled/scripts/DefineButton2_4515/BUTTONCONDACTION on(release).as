on(release){
   _root.playSoundOnce("menu","shotgun");
   goAhead = true;
   _root.charSelect[2] = 1;
   _root.teamSelect = [0,1,2];
   _root.arenaSelect = 1;
   _root.recentSpawnChar = 1;
   _root.survivalKills = 0;
   gotoAndPlay(51);
}
