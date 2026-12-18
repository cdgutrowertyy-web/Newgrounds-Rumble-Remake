on(press){
   if(_parent._currentframe == 1)
   {
      _root.preserveData.pname = _parent.nameText.text;
      _root.preserveData.saveAll();
   }
   _root.gotoAndPlay(15);
}
