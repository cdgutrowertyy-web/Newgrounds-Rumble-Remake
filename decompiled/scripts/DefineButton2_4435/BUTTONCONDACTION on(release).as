on(release){
   if(type2._currentframe == 3)
   {
      type2.gotoAndStop(2);
      return undefined;
   }
   _root.preserveData.numPlayers = 1;
   i = 2;
   while(i <= 4)
   {
      if(this["type" + i]._currentframe == 1)
      {
         _root.preserveData.numPlayers++;
      }
      i++;
   }
   _root.playMode = 2;
   _root.playSoundOnce("menu","shotgun");
   goAhead = true;
   curChar = 1;
   _root.arenaSelect = levelInfoDisplay._currentframe - 1;
   _root.charSelect = [0,0,0,0,0];
   _root.teamSelect = [0,0,0,0,0];
   teamMap = new Array();
   teamMap = [0,0,0,0,0];
   curTeam = 0;
   chi = 1;
   while(chi <= 4)
   {
      _root.charSelect[curChar] = this["charDisplay" + chi]._currentframe;
      if(chi < 3 || this["type" + chi]._currentframe != 3)
      {
         trace(member(this["skullCross" + chi]._currentframe,teamMap));
         if(member(this["skullCross" + chi]._currentframe,teamMap) > 0)
         {
            _root.teamSelect[curChar] = _root.teamSelect[member(this["skullCross" + chi]._currentframe,teamMap)];
            teamMap[chi] = this["skullCross" + chi]._currentframe;
         }
         else
         {
            curTeam++;
            _root.teamSelect[curChar] = curTeam;
            teamMap[chi] = this["skullCross" + chi]._currentframe;
         }
         curChar++;
      }
      chi++;
   }
   trace("chars " + _root.charSelect);
   trace("teams " + _root.teamSelect);
   if(curTeam <= 1)
   {
      utWarning._visible = true;
   }
   else
   {
      _root.preserveData.lastVersusSetup = [0,charDisplay1._currentframe,charDisplay2._currentframe,charDisplay3._currentframe,charDisplay4._currentframe,skullCross1._currentframe,skullCross2._currentframe,skullCross3._currentframe,skullCross4._currentframe,type2._currentframe,type3._currentframe,type4._currentframe];
      _root.gotoAndStop(3);
   }
}
