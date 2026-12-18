onClipEvent(enterFrame){
   if(someVar >= 0)
   {
      someVar--;
   }
   else
   {
      percent_loaded = _root.getPercentLoaded();
      if(percent_loaded == undefined || _root.getPercentLoaded == undefined)
      {
         if(_root.getBytesTotal() > 8 && _root.getBytesLoaded() >= _root.getBytesTotal())
         {
            this.gotoAndStop(2);
         }
      }
      else if(percent_loaded >= 100)
      {
         this.gotoAndStop(2);
      }
   }
}
