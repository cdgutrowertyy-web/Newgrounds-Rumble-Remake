onClipEvent(enterFrame){
   if(_root.char2.charIn._currentframe == 3 || _root.char2.charIn._currentframe == 6)
   {
      if(_root.char2.charIn.spriteIn._currentframe == 2)
      {
         this.gotoAndPlay(1);
         this._x = _root.char2._x;
         this._y = _root.char2._y;
      }
   }
}
