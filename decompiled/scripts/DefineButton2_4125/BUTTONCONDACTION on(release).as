on(release){
   _root.playSoundOnce("menu","menu-press");
   challengeInfo.challengeID = 7;
   challengeInfo.challengeName.text = challengeInfo.challengeID + ". Convict At Small";
   challengeInfo.challengeDescription.text = "Hop into the role of Convict once again to knock over a couple more good guys. To make things a little harder this time, we\'re making you 3 feet tall.";
   challengeInfo.hero1.gotoAndStop(10);
   challengeInfo.hero2.gotoAndStop(14);
   challengeInfo.hero3.gotoAndStop(14);
   challengeInfo.opp1.gotoAndStop(9);
   challengeInfo.opp2.gotoAndStop(2);
   challengeInfo.opp3.gotoAndStop(14);
   challengeInfo.arena.gotoAndStop(2);
}
