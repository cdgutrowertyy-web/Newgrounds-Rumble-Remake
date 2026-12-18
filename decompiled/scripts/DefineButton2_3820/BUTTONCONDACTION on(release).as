on(release){
   if(newAccountName.text == "INVALID NAME" || newAccountName.text == "" || newAccountName.text == "TYPE YOUR NAME")
   {
      newAccountName.text = "INVALID NAME";
   }
   else
   {
      _root.preserveData.pname = newAccountName.text;
      gotoAndStop(1);
   }
}
