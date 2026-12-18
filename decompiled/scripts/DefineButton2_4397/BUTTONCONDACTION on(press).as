on(press){
   i = this.id + 1;
   while(i <= 4)
   {
      if(_parent["type" + i]._currentframe == 1)
      {
         _parent["type" + i].gotoAndStop(2);
      }
      i++;
   }
   i = this.id - 1;
   while(i >= 2)
   {
      if(_parent["type" + i]._currentframe == 3)
      {
         _parent["type" + i].gotoAndStop(2);
      }
      i--;
   }
   _root.playSoundOnce("menu","hit1");
   gotoAndStop(2);
}
