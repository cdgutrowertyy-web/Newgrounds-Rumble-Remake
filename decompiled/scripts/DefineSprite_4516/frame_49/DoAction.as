stop();
goAhead = false;
currentBest = 0;
i = 1;
while(i <= 11)
{
   if(_root.preserveData.survivalRecords[i] > currentBest)
   {
      currentBest = _root.preserveData.survivalRecords[i];
      trace("current best becomes " + _root.preserveData.survivalRecords[i] + " from " + i);
   }
   i++;
}
recordChar.text = _root.preserveData.survivalRecords[1];
recordAll.text = currentBest;
