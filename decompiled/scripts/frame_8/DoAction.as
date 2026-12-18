function loadChallenge()
{
   _root.preserveData.playMode = 3;
   _root.preserveData.challengeID = challenge.challengeInfo.challengeID;
   i = 1;
   while(i <= 3)
   {
      if(challenge.challengeInfo["hero" + i]._currentframe >= 13)
      {
         break;
      }
      charSelect[i] = challenge.challengeInfo["hero" + i]._currentframe;
      teamSelect[i] = 1;
      i++;
   }
   ii = i;
   while(ii <= 4)
   {
      if(challenge.challengeInfo["opp" + (ii - i + 1)]._currentframe < 13)
      {
         charSelect[ii] = challenge.challengeInfo["opp" + (ii - i + 1)]._currentframe;
         teamSelect[ii] = 2;
      }
      else
      {
         teamSelect[ii] = 0;
      }
      ii++;
   }
   arenaSelect = challenge.challengeInfo.arena._currentframe;
   delete _root.levelID;
   delete _root.preserveData.levelID;
   if(_root.preserveData.challengeID == 11)
   {
      _root.teamSelect = [0,1,2,3,4];
   }
   _root.gotoAndStop(3);
}
_root.preserveData.playSong(6);
