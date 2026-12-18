onClipEvent(load){
   this.id = 1;
   if(_root.preserveData.lastVersusSetup.length > 0)
   {
      gotoAndStop(_root.preserveData.lastVersusSetup[1]);
      charNameText.text = _parent.charNames[_root.preserveData.lastVersusSetup[1]];
   }
   else
   {
      gotoAndStop(1);
   }
}
