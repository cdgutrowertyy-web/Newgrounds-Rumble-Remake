on(release){
   _root.playSoundOnce("menu","menu-press");
   challengeInfo.challengeID = 12;
   challengeInfo.challengeName.text = challengeInfo.challengeID + ". Royal Grumble Pt. 2";
   challengeInfo.challengeDescription.text = "It\'s NG\'s greatest villains versus NG\'s greatest heroes. You\'ll be playing as the villians since, frankly, evil is cooler.";
   challengeInfo.hero1.gotoAndStop(7);
   challengeInfo.hero2.gotoAndStop(10);
   challengeInfo.hero3.gotoAndStop(14);
   challengeInfo.opp1.gotoAndStop(2);
   challengeInfo.opp2.gotoAndStop(9);
   challengeInfo.opp3.gotoAndStop(14);
   challengeInfo.arena.gotoAndStop(10);
}
