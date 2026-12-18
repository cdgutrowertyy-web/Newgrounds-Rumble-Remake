_root.charSelect[1] = 1;
i = 1;
while(i <= 13)
{
   if(i != 12)
   {
      this["port" + i].gotoAndStop(i);
   }
   i++;
}
if(!_root.preserveData.unlockPiconjo)
{
   this.port7.gotoAndStop(15);
}
if(!_root.preserveData.unlockConvict)
{
   this.port10.gotoAndStop(16);
}
