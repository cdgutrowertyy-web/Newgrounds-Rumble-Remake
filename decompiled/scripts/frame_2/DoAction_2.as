function routineMedalCheck()
{
   scomp = 0;
   i = 1;
   while(i <= 13)
   {
      if(_root.preserveData.storyCompleted[i])
      {
         scomp++;
      }
      i++;
   }
   ccomp = 0;
   i = 1;
   while(i <= 12)
   {
      if(_root.preserveData.challengeCompleted[i])
      {
         ccomp++;
      }
      i++;
   }
   gcomp = scomp * 3 + ccomp * 2 + _root.preserveData.unlockPiconjo * 5 + _root.preserveData.unlockConvict * 5 + _root.preserveData.unlockSurvivalMode * 6 + _root.preserveData.unlockPaddedCell * 4 + _root.preserveData.unlockJunkyard * 4 + _root.preserveData.unlockRegeneration * 4 + _root.preserveData.unlockOrbiter * 4 + _root.preserveData.unlockTrainingRoom * 4 + _root.preserveData.trainingCompleted * 4;
   trace("GCOMP " + gcomp);
   if(!_root.preserveData.storyMedal && scomp >= 12)
   {
      _root.preserveData.storyMedal = true;
      unlockMedal("The Eventuallyending Story");
   }
   if(!_root.preserveData.challengeMedal && ccomp >= 12)
   {
      _root.preserveData.challengeMedal = true;
      unlockMedal("Diplomatically Challenged");
   }
   if(!_root.preserveData.completeMedal && gcomp >= 100)
   {
      _root.preserveData.completeMedal = true;
      unlockMedal("Transgressive Compulsive");
   }
   if(!_root.preserveData.goldMedal && _root.preserveData.groundsGold >= 5000)
   {
      _root.preserveData.goldMedal = true;
      unlockMedal("Wall Street Brawler");
   }
}
routineMedalCheck();
if(_root.preserveData.mechanics > 1)
{
   _quality = "HIGH";
}
else if(_quality == "LOW")
{
   _quality = "MEDIUM";
}
_root.preserveData.numPlayers = 1;
_root.preserveData.playSong(6);
stop();
charNames = new Array();
charNames = ["","Alloy","Pico","P-Bot","Nene","S\'asshole","Salad Fingers","Piconjo","Tankman","A. Hominid","Convict","Hank","Henchman","Fancy Pants"];
charSelect = new Array();
teamSelect = new Array();
_root.preserveData.saveAll();
