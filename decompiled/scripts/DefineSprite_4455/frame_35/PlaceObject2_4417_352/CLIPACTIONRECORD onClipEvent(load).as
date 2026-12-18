onClipEvent(load){
   if(_root.preserveData.lastVersusSetup.length > 0)
   {
      gotoAndStop(_root.preserveData.lastVersusSetup[5]);
   }
   else
   {
      gotoAndStop(1);
   }
}
