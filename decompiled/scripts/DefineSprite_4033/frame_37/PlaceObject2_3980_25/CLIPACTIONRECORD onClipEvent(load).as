onClipEvent(load){
   function updateSlider()
   {
      if(Math.abs(_root._ymouse - 382) < 12)
      {
         if(Math.abs(_root._xmouse - 274) < 26)
         {
            this._x = 267 - _parent._x;
            _root.preserveData.enableSFX = false;
         }
         else if(Math.abs(_root._xmouse - 366) < 26)
         {
            this._x = 360 - _parent._x;
            _root.preserveData.enableSFX = true;
         }
      }
   }
   if(_root.preserveData.enableSFX == false)
   {
      this._x = 267 - _parent._x;
   }
   else if(_root.preserveData.enableSFX == true)
   {
      this._x = 360 - _parent._x;
   }
}
