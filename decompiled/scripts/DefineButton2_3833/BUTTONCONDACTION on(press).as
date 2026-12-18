on(press){
   _root.playSoundOnce("menu","shotgun");
   if(_root.playMode == 5)
   {
      _root.preserveData.restartTraining = true;
   }
   _root.gotoAndStop(13);
}
