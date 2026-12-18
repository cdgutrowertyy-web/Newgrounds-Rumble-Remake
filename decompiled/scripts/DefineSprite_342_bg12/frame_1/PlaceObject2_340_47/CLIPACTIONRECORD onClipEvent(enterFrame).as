onClipEvent(enterFrame){
   if(_root.paused)
   {
      stop();
   }
   else if(_currentframe == 1)
   {
      i = 1;
      while(i <= _root.numChars)
      {
         if(_root["char" + i].hp < _root["char" + i].maxhp / 2)
         {
            gotoAndPlay(2);
            return undefined;
         }
         i++;
      }
   }
   else
   {
      if(_currentframe == _totalframes)
      {
         stop();
      }
      else
      {
         if(_root.aCounter % 2 == 0 && _currentframe >= 148)
         {
            _root.screenShake = 10;
         }
         play();
      }
      if(_currentframe == 150)
      {
         _root.part100.vend.gotoAndPlay(2);
         i = 1;
         while(i <= _root.numChars)
         {
            if(_root["char" + i].dSeg == 2)
            {
               _root["char" + i]._y -= 10;
               _root["char" + i].ySpeed = -4;
               _root["char" + i].xSpeed /= 2;
               _root["char" + i].dSeg = -1;
            }
            i++;
         }
         _root.seg1.segIn.gotoAndStop(2);
         _root.seg2.segIn.gotoAndStop(2);
      }
   }
}
