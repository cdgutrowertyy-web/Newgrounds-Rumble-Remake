onClipEvent(load){
   if(_root.preserveData.pname == "")
   {
      this.gotoAndStop(2);
   }
   else
   {
      this.gotoAndStop(1);
   }
}
