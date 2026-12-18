onClipEvent(enterFrame){
   if(this._currentframe > 2 && !this.hitTest(_root._xmouse,_root._ymouse,false))
   {
      gotoAndStop(this._currentframe - 3);
   }
}
