onClipEvent(load){
   this.id = 3;
   if(_root.preserveData.lastVersusSetup.length > 0)
   {
      gotoAndStop(_root.preserveData.lastVersusSetup[3]);
      charNameText.text = _parent.charNames[_root.preserveData.lastVersusSetup[3]];
   }
   else
   {
      gotoAndStop(3);
   }
}
