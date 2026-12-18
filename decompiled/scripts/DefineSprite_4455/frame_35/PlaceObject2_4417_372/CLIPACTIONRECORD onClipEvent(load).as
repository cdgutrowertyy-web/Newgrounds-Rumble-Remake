onClipEvent(load){
   if(_root.preserveData.lastVersusSetup.length > 0)
   {
      gotoAndStop(_root.preserveData.lastVersusSetup[7]);
   }
   else
   {
      gotoAndStop(3);
   }
}
