on(release){
   _root.playSoundOnce("menu","menu-press");
   challengeInfo.challengeID = 9;
   challengeInfo.challengeName.text = challengeInfo.challengeID + ". Fight or Flight";
   challengeInfo.challengeDescription.text = "Survive for at least two minutes while an enraged team of 3 relentlessly chases you and tries to kill you. Happy birthday.";
   challengeInfo.hero1.gotoAndStop(5);
   challengeInfo.hero2.gotoAndStop(14);
   challengeInfo.hero3.gotoAndStop(14);
   challengeInfo.opp1.gotoAndStop(4);
   challengeInfo.opp2.gotoAndStop(3);
   challengeInfo.opp3.gotoAndStop(6);
   challengeInfo.arena.gotoAndStop(9);
}
