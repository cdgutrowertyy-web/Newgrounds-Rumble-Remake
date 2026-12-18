on(release){
   _root.playSoundOnce("menu","menu-change");
   if(charDisplay1._currentframe == 1)
   {
      charDisplay1.gotoAndStop(charDisplay1._totalframes);
   }
   else
   {
      charDisplay1.prevFrame();
   }
   if(charDisplay1._currentframe == 7 && !_root.preserveData.unlockPiconjo || charDisplay1._currentframe == 10 && !_root.preserveData.unlockConvict || charDisplay1._currentframe == 12)
   {
      charDisplay1.prevFrame();
   }
   charNameText1.text = _root.charNames[charDisplay1._currentframe];
}
