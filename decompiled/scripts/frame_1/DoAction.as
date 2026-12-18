Stage.showMenu = false;
stop();
getPercentLoaded = com.Newgrounds.NewgroundsAPI.getPercentLoaded;
_global.unlockMedal = function(medal_name)
{
   trace("medal " + com.Newgrounds.NewgroundsAPI.getMedal(medal_name));
   var _loc3_ = com.Newgrounds.NewgroundsAPI.getMedal(medal_name);
   _loc3_.unlock();
   _root.medalTime = 100;
   trace("UNLOCK " + medal_name);
};
