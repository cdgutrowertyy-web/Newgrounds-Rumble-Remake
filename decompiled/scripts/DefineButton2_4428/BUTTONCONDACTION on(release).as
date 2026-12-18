on(release){
   _root.playSoundOnce("menu","menu-change");
   if(charDisplay2._currentframe == charDisplay2._totalframes)
   {
      charDisplay2.gotoAndStop(1);
   }
   else
   {
      charDisplay2.nextFrame();
   }
   if(charDisplay2._currentframe == 7 && !_root.preserveData.unlockPiconjo || charDisplay2._currentframe == 10 && !_root.preserveData.unlockConvict || charDisplay2._currentframe == 12)
   {
      charDisplay2.nextFrame();
   }
   charNameText2.text = _root.charNames[charDisplay2._currentframe];
}
