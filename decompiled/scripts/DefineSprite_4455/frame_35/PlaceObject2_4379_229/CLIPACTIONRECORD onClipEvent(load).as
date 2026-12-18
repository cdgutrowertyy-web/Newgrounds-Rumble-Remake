onClipEvent(load){
   this.id = 4;
   if(_root.preserveData.lastVersusSetup.length > 0)
   {
      gotoAndStop(_root.preserveData.lastVersusSetup[4]);
      charNameText.text = _parent.charNames[_root.preserveData.lastVersusSetup[4]];
   }
   else
   {
      gotoAndStop(4);
   }
}
