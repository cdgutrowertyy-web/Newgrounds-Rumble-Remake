onClipEvent(mouseDown){
   i = 1;
   while(i <= 8)
   {
      if(this["unl" + i].hitTest(_root._xmouse,_root._ymouse,true))
      {
         _parent.descriptionText.text = descriptions[i];
         break;
      }
      i++;
   }
}
