on(release){
   _root.playSoundOnce("menu","menu-change");
   if(charDisplay1._currentframe == charDisplay1._totalframes)
   {
      charDisplay1.gotoAndStop(1);
   }
   else
   {
      charDisplay1.nextFrame();
   }
   if(charDisplay1._currentframe == 7 && !_root.preserveData.unlockPiconjo || charDisplay1._currentframe == 10 && !_root.preserveData.unlockConvict || charDisplay1._currentframe == 12)
   {
      charDisplay1.nextFrame();
   }
   charNameText1.text = _root.charNames[charDisplay1._currentframe];
}
