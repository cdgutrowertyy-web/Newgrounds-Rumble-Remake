on(press){
   if(this.id > 2)
   {
      _parent.multipWarning._visible = true;
   }
   i = this.id - 1;
   while(i >= 2)
   {
      _parent["type" + i].gotoAndStop(1);
      i--;
   }
   _root.playSoundOnce("menu","hit1");
   gotoAndStop(1);
}
