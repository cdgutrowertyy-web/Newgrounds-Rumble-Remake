on(press){
   i = this.id + 1;
   while(i <= 4)
   {
      _parent["type" + i].gotoAndStop(3);
      i++;
   }
   _root.playSoundOnce("menu","miss1");
   gotoAndStop(3);
}
