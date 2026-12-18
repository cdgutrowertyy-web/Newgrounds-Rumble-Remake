onClipEvent(enterFrame){
   if(_alpha < 20 && _parent._parent.rageMode > 18 && random(4) == 0)
   {
      _alpha = 80;
      _X = random(40) - 20;
      _Y = random(40);
   }
   else
   {
      _Y = _Y - (_parent._parent.ySpeed / 2 + 3);
      _alpha = _alpha - 3;
   }
}
