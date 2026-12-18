onClipEvent(load){
   this.id = 2;
   if(_root.preserveData.lastVersusSetup.length > 0)
   {
      gotoAndStop(_root.preserveData.lastVersusSetup[9]);
   }
   else
   {
      gotoAndStop(2);
   }
}
