stop();
goAhead = false;
i = 1;
while(i <= 13)
{
   if(!_root.preserveData.storyCompleted[i])
   {
      this["cm" + i]._visible = false;
   }
   i++;
}
