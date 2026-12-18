onClipEvent(load){
   this.id = 3;
   if(_root.preserveData.lastVersusSetup.length > 0)
   {
      gotoAndStop(_root.preserveData.lastVersusSetup[10]);
   }
   else
   {
      gotoAndStop(2);
   }
}
