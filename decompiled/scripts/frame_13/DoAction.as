trace("BEF " + _root.preserveData.playMode + " or " + _root.playMode);
_root._x = 0;
_root._y = 0;
_root._xscale = 100;
_root._yscale = 100;
if(_root.preserveData.playMode != 2)
{
   _root.preserveData.numPlayers = 1;
}
_root.preserveData.playMode = _root.playMode;
_root.preserveData.levelID = _root.levelID;
_root.preserveData.preserveData = true;
_root.preserveData.saveAll();
for(ali in _root)
{
   if(!_root[ali].preserveData)
   {
      _root[ali].removeMovieClip();
   }
   if(!_root[ali].preserveData && !_root[ali] == undefined)
   {
      _root[ali].unloadMovie();
   }
}
_root.onEnterFrame = null;
delete _root.onEnterFrame;
_root.playMode = _root.preserveData.playMode;
_root.levelID = _root.preserveData.levelID;
_root._x = 0;
_root._y = 0;
if(_root.preserveData.playMode == undefined)
{
   _root.gotoAndStop(2);
}
else if(_root.preserveData.playMode == 6)
{
   _root.playMode = 3;
   _root.preserveData.playMode = 3;
   _root.gotoAndStop(8);
}
else if(_root.playMode >= 1 && _root.playMode <= 4 || _root.playMode == 5 && _root.preserveData.restartTraining)
{
   _root.gotoAndStop(3);
}
else
{
   _root.gotoAndStop(2);
}
