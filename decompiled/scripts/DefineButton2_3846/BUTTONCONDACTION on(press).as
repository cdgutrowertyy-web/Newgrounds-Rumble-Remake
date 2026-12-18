on(press){
   stopAllSounds();
   _root.preserveData.enableBGM = true;
   _root.preserveData.curSong = 0;
   _root.preserveData.playSong(_root.preserveData.storedSong);
   _root.playSoundOnce("menu","hit1");
}
