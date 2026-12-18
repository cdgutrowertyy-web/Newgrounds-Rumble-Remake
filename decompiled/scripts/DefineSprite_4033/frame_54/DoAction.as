matchesPlayedText.text = _root.preserveData.matchesWon + _root.preserveData.matchesLost;
if(_root.preserveData.matchesWon > 0 || _root.preserveData.matchesLost > 0)
{
   successRateText.text = Math.floor(_root.preserveData.matchesWon / (_root.preserveData.matchesWon + _root.preserveData.matchesLost) * 100) + "%";
}
else
{
   successRateText.text = "N/A";
}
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
storyCompletionText.text = Math.ceil(scomp * 8.333333333333334) + "%";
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
challengeCompletionText.text = Math.ceil(ccomp * 8.33333333) + "%";
gComp = scomp * 3 + ccomp * 2 + _root.preserveData.unlockPiconjo * 5 + _root.preserveData.unlockConvict * 5 + _root.preserveData.unlockSurvivalMode * 6 + _root.preserveData.unlockPaddedCell * 4 + _root.preserveData.unlockJunkyard * 4 + _root.preserveData.unlockRegeneration * 4 + _root.preserveData.unlockOrbiter * 4 + _root.preserveData.unlockTrainingRoom * 4 + _root.preserveData.trainingCompleted * 4;
if(gComp < 100)
{
   easterEgg._visible = false;
}
gameCompletionText.text = gComp + "%";
_root.routineMedalCheck();
