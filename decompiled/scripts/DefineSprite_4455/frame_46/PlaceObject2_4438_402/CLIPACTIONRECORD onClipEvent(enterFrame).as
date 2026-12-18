onClipEvent(enterFrame){
   if(_visible && this.hitTest(_root._xmouse,_root._ymouse,true))
   {
      this._visible = false;
   }
}
