onClipEvent(load){
   function updateSlider()
   {
      if(Math.abs(_root._ymouse - 339) < 12)
      {
         if(Math.abs(_root._xmouse - 274) < 26)
         {
            this._x = 267 - _parent._x;
            _root.preserveData.enableBGM = false;
         }
         else if(Math.abs(_root._xmouse - 366) < 26)
         {
            this._x = 360 - _parent._x;
            _root.preserveData.enableBGM = true;
         }
      }
   }
   if(_root.preserveData.enableBGM == false)
   {
      this._x = 267 - _parent._x;
   }
   else if(_root.preserveData.enableBGM == true)
   {
      this._x = 360 - _parent._x;
   }
}
