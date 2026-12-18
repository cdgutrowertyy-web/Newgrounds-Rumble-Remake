challengeInfo.challengeID = 1;
challengeInfo.challengeName.text = challengeInfo.challengeID + ". Tyrant Piconjo";
challengeInfo.challengeDescription.text = "Piconjo is terrorizing the portal again, submitting 5-second Flash animations and flailing his genitals in public. A team of do-gooders have been dispatched to clean up the mess.";
challengeInfo.hero1.gotoAndStop(8);
challengeInfo.hero2.gotoAndStop(9);
challengeInfo.hero3.gotoAndStop(2);
challengeInfo.opp1.gotoAndStop(7);
challengeInfo.opp2.gotoAndStop(14);
challengeInfo.opp3.gotoAndStop(14);
challengeInfo.arena.gotoAndStop(1);
i = 1;
while(i <= 12)
{
   if(!_root.preserveData.challengeCompleted[i])
   {
      this["cm" + i]._visible = false;
   }
   i++;
}
