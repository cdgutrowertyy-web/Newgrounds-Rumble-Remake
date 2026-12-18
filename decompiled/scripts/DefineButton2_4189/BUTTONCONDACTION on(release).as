on(release){
   _root.playSoundOnce("menu","shotgun");
   _root.playMode = 3;
   _root.preserveData.playMode = 3;
   _parent.goAhead = true;
   _root.loadChallenge(challengeID);
}
