onClipEvent(load){
   if(_root.preserveData.lastVersusSetup.length > 0)
   {
      gotoAndStop(_root.preserveData.lastVersusSetup[6]);
   }
   else
   {
      gotoAndStop(2);
   }
}
