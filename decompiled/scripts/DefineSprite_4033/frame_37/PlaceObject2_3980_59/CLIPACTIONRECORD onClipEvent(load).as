onClipEvent(load){
   function updateSlider()
   {
      if(Math.abs(_root._ymouse - 291) < 12)
      {
         if(Math.abs(_root._xmouse - 274) < 26)
         {
            this._x = 267 - _parent._x;
            _root.preserveData.enableCam = false;
         }
         else if(Math.abs(_root._xmouse - 366) < 26)
         {
            this._x = 360 - _parent._x;
            _root.preserveData.enableCam = true;
         }
      }
   }
   if(_root.preserveData.enableCam == false)
   {
      this._x = 267 - _parent._x;
   }
   else if(_root.preserveData.enableCam == true)
   {
      this._x = 360 - _parent._x;
   }
}
