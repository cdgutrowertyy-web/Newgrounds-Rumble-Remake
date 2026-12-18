onClipEvent(enterFrame){
   if(_currentframe + playIt > maxFrames)
   {
      playIt = -1;
   }
   else if(_currentframe + playIt == 0)
   {
      playIt = 1;
   }
   gotoAndStop(_currentframe + playIt);
}
