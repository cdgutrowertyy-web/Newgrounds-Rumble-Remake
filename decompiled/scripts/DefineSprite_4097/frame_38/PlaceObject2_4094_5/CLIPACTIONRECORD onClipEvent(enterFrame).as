onClipEvent(enterFrame){
   i = 1;
   while(i <= 8)
   {
      if(this["unl" + i].hitTest(_root._xmouse,_root._ymouse,true))
      {
         if(_parent.descriptionText.text != "You don\'t have enough Grounds Gold for that. Get outta here, ya bum.")
         {
            _parent.descriptionText.text = descriptions[i];
         }
         break;
      }
      if(i == 8)
      {
         _parent.descriptionText.text = "Mouse over an unlockable to see a description of it here. If you have enough Grounds Gold, you can purchase the item by clicking on it.";
      }
      i++;
   }
}
