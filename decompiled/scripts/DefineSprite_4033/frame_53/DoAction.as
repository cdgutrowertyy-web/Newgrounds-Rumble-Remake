function resetButtons()
{
   trace("RESETS BUTTONS");
   i = 1;
   while(i <= 7)
   {
      this["k" + i].gotoAndStop(1);
      i++;
   }
}
resetButtons();
myListener = new Object();
myListener.onKeyDown = function()
{
   trace("READS KEYS");
   i = 1;
   while(i <= 7)
   {
      trace("k" + i + " is on frame " + _root.options["k" + i]._currentframe);
      if(_root.options["k" + i]._currentframe == 2)
      {
         trace("finds " + i);
         if(Key.getAscii() > 0)
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = Key.getAscii();
         }
         else if(Key.isDown(37))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -1;
         }
         else if(Key.isDown(39))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -2;
         }
         else if(Key.isDown(38))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -3;
         }
         else if(Key.isDown(40))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -4;
         }
         else if(Key.isDown(16))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -5;
         }
         else if(Key.isDown(17))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -6;
         }
         else if(Key.isDown(18))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -7;
         }
         else if(Key.isDown(20))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -8;
         }
         else if(Key.isDown(9))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -9;
         }
         else if(Key.isDown(46))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -10;
         }
         else if(Key.isDown(45))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -11;
         }
         else if(Key.isDown(36))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -12;
         }
         else if(Key.isDown(35))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -13;
         }
         else if(Key.isDown(34))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -14;
         }
         else if(Key.isDown(33))
         {
            _root.preserveData.customKeys[_root.options.settingFor][i - 1] = -15;
         }
         _root.options.resetButtons();
         break;
      }
      i++;
   }
};
Key.addListener(myListener);
