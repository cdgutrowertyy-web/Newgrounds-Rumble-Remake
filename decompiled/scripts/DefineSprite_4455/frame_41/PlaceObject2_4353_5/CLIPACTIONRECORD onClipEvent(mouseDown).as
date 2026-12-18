onClipEvent(mouseDown){
   if(_parent.rightArrow.hitTest(_root._xmouse,_root._ymouse,true))
   {
      _root.playSoundOnce("menu","menu-change");
      do
      {
         nextFrame();
         if(this._currentframe == this._totalframes)
         {
            this.gotoAndStop(2);
         }
      }
      while(!_root.preserveData.unlockJunkyard && this._currentframe == 4 || !_root.preserveData.unlockPaddedCell && this._currentframe == 11 || !_root.preserveData.unlockTrainingRoom && this._currentframe == 12);
   }
   else if(_parent.leftArrow.hitTest(_root._xmouse,_root._ymouse,true))
   {
      _root.playSoundOnce("menu","menu-change");
      do
      {
         prevFrame();
         if(this._currentframe == 1)
         {
            this.gotoAndStop(this._totalframes - 1);
         }
      }
      while(!_root.preserveData.unlockJunkyard && this._currentframe == 4 || !_root.preserveData.unlockPaddedCell && this._currentframe == 11 || !_root.preserveData.unlockTrainingRoom && this._currentframe == 12);
   }
   _parent.levelDisplay = this._currentframe - 1;
   _parent.displayInfo();
}
