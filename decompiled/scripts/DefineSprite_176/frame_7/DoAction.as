do
{
   pupFrame = _parent.poss[random(_parent.poss.length)];
}
while(pupFrame == 9 && !_root.preserveData.unlockOrbiter || pupFrame == 11 && !_root.preserveData.unlockRegeneration);
_parent.gotoAndStop(pupFrame);
