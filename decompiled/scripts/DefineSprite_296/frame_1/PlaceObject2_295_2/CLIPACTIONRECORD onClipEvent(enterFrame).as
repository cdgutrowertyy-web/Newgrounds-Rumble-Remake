onClipEvent(enterFrame){
   if(_root.char1.charIn._currentframe == 3 || _root.char1.charIn._currentframe == 6)
   {
      if(_root.char1.charIn.spriteIn._currentframe == 2)
      {
         this.gotoAndPlay(1);
         this._x = _root.char1._x;
         this._y = _root.char1._y;
      }
   }
}
