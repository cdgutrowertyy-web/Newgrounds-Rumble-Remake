on(release){
   _root.playSoundOnce("menu","menu-change");
   if(charDisplay4._currentframe == 1)
   {
      charDisplay4.gotoAndStop(charDisplay4._totalframes);
   }
   else
   {
      charDisplay4.prevFrame();
   }
   if(charDisplay4._currentframe == 7 && !_root.preserveData.unlockPiconjo || charDisplay4._currentframe == 10 && !_root.preserveData.unlockConvict || charDisplay4._currentframe == 12)
   {
      charDisplay4.prevFrame();
   }
   charNameText4.text = _root.charNames[charDisplay4._currentframe];
}
