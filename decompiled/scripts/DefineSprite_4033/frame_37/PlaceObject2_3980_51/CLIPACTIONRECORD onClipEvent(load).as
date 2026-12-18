onClipEvent(load){
   function updateSlider()
   {
      if(Math.abs(_root._ymouse - 153) < 20)
      {
         if(Math.abs(_root._xmouse - 274) < 26)
         {
            this._x = 267 - _parent._x;
            _root.preserveData.difficulty = 1;
         }
         else if(Math.abs(_root._xmouse - 366) < 26)
         {
            this._x = 360 - _parent._x;
            _root.preserveData.difficulty = 2;
         }
         else if(Math.abs(_root._xmouse - 462) < 26)
         {
            this._x = 455 - _parent._x;
            _root.preserveData.difficulty = 3;
         }
      }
   }
   if(_root.preserveData.difficulty == 1)
   {
      this._x = 267 - _parent._x;
   }
   else if(_root.preserveData.difficulty == 2)
   {
      this._x = 360 - _parent._x;
   }
   else if(_root.preserveData.difficulty == 3)
   {
      this._x = 455 - _parent._x;
   }
}
