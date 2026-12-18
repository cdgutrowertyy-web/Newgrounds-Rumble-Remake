onClipEvent(enterFrame){
   if(outward)
   {
      _rotation = _rotation + 8;
      _alpha = _alpha + 3;
      _xscale = _xscale + 5;
      _yscale = _yscale + 5;
      if(_xscale > 100)
      {
         outward = false;
      }
   }
   else if(_xscale < 10)
   {
      if(random(15) == 0)
      {
         outward = true;
         _X = random(40) - 20;
         _Y = random(40);
      }
   }
   else
   {
      _rotation = _rotation + 5;
      _alpha = _alpha - 3;
      _xscale = _xscale - 5;
      _yscale = _yscale - 5;
   }
}
