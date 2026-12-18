onClipEvent(load){
   if(_root.preserveData.skipSurvivalIntro)
   {
      this.gotoAndPlay(18);
   }
   _root.preserveData.skipSurvivalIntro = false;
}
