on(release){
   _root.playSoundOnce("menu","menu-change");
   if(charDisplay3._currentframe == 1)
   {
      charDisplay3.gotoAndStop(charDisplay3._totalframes);
   }
   else
   {
      charDisplay3.prevFrame();
   }
   if(charDisplay3._currentframe == 7 && !_root.preserveData.unlockPiconjo || charDisplay3._currentframe == 10 && !_root.preserveData.unlockConvict || charDisplay3._currentframe == 12)
   {
      charDisplay3.prevFrame();
   }
   charNameText3.text = _root.charNames[charDisplay3._currentframe];
}
