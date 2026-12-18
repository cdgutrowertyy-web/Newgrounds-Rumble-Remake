on(release){
   _root.playSoundOnce("menu","menu-change");
   if(charDisplay2._currentframe == 1)
   {
      charDisplay2.gotoAndStop(charDisplay2._totalframes);
   }
   else
   {
      charDisplay2.prevFrame();
   }
   if(charDisplay2._currentframe == 7 && !_root.preserveData.unlockPiconjo || charDisplay2._currentframe == 10 && !_root.preserveData.unlockConvict || charDisplay2._currentframe == 12)
   {
      charDisplay2.prevFrame();
   }
   charNameText2.text = _root.charNames[charDisplay2._currentframe];
}
