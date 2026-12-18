onClipEvent(load){
   this.id = 2;
   if(_root.preserveData.lastVersusSetup.length > 0)
   {
      gotoAndStop(_root.preserveData.lastVersusSetup[2]);
      charNameText.text = _parent.charNames[_root.preserveData.lastVersusSetup[2]];
   }
   else
   {
      gotoAndStop(2);
   }
}
