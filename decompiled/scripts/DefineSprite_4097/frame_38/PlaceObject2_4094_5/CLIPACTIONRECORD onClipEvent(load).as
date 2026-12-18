onClipEvent(load){
   function buySomething(id)
   {
      if(_root.preserveData.groundsGold >= costs[id])
      {
         this["unl" + id].lockButton._visible = false;
         _root.playSoundOnce("menu","purchase");
         _root.preserveData.groundsGold -= costs[id];
         _root.routineMedalCheck();
         if(id == 1)
         {
            _root.preserveData.unlockConvict = true;
         }
         if(id == 2)
         {
            _root.preserveData.unlockPiconjo = true;
         }
         if(id == 3)
         {
            _root.preserveData.unlockJunkyard = true;
         }
         if(id == 4)
         {
            _root.preserveData.unlockPaddedCell = true;
         }
         if(id == 5)
         {
            _root.preserveData.unlockTrainingRoom = true;
         }
         if(id == 6)
         {
            _root.preserveData.unlockOrbiter = true;
         }
         if(id == 7)
         {
            _root.preserveData.unlockRegeneration = true;
         }
         if(id == 8)
         {
            _root.preserveData.unlockSurvivalMode = true;
         }
      }
      else
      {
         trace("Can\'t afford");
         _parent.descriptionText.text = "You don\'t have enough Grounds Gold for that. Get outta here, ya bum.";
      }
   }
   descriptions = new Array();
   descriptions = ["","Unlock Convict as a playable character in Story, Survival, and Versus Mode. Play as every character in the game at once.","Unlock Piconjo as a playable character in Story, Survival, and Versus Mode. Hell hath no place for the dark reflection of NG\'s beloved Pico.","Unlock The Junkyard as a playable arena in Versus Mode. Watch for the compactor. It\'ll take care of you in a hurry.","Unlock Padded Cell as a playable arena in Versus Mode. See solitary confinement through the mangled vision of Convict.","Unlock Training Room as a playable arena in Versus Mode. Pure, unobstructed combat.","Unlock Orbiter as a collectable pickup in all modes. Orbiter encircles you with three volatile little balls of fun that explode on enemy impact.","Unlock Regeneration as a collectable pickup in all modes. Regeneration continuously builds back lost health.","Unlock Survival Mode. Take on as many opponents as you can possibly endure. Great first-time Grounds Gold payout."];
   costs = new Array();
   costs = [0,1250,1500,800,1200,400,500,650,1000];
   if(_root.preserveData.unlockConvict)
   {
      unl1.lockButton._visible = false;
   }
   if(_root.preserveData.unlockPiconjo)
   {
      unl2.lockButton._visible = false;
   }
   if(_root.preserveData.unlockJunkyard)
   {
      unl3.lockButton._visible = false;
   }
   if(_root.preserveData.unlockPaddedCell)
   {
      unl4.lockButton._visible = false;
   }
   if(_root.preserveData.unlockTrainingRoom)
   {
      unl5.lockButton._visible = false;
   }
   if(_root.preserveData.unlockOrbiter)
   {
      unl6.lockButton._visible = false;
   }
   if(_root.preserveData.unlockRegeneration)
   {
      unl7.lockButton._visible = false;
   }
   if(_root.preserveData.unlockSurvivalMode)
   {
      unl8.lockButton._visible = false;
   }
}
