on(release){
   _root.playSoundOnce("menu","menu-change");
   if(charDisplay3._currentframe == charDisplay3._totalframes)
   {
      charDisplay3.gotoAndStop(1);
   }
   else
   {
      charDisplay3.nextFrame();
   }
   if(charDisplay3._currentframe == 7 && !_root.preserveData.unlockPiconjo || charDisplay3._currentframe == 10 && !_root.preserveData.unlockConvict || charDisplay3._currentframe == 12)
   {
      charDisplay3.nextFrame();
   }
   charNameText3.text = _root.charNames[charDisplay3._currentframe];
}
