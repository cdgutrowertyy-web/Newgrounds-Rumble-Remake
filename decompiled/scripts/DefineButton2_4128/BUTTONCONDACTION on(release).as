on(release){
   _root.playSoundOnce("menu","menu-press");
   challengeInfo.challengeID = 10;
   challengeInfo.challengeName.text = challengeInfo.challengeID + ". Bad Wiring";
   challengeInfo.challengeDescription.text = "It\'s after-hours at Nene\'s convenience store, and the only source of light is that damned sputtering fluorescent piece of crap. Hope you ate your carrots, because you\'ll be fighting largely in the dark.";
   challengeInfo.hero1.gotoAndStop(6);
   challengeInfo.hero2.gotoAndStop(14);
   challengeInfo.hero3.gotoAndStop(14);
   challengeInfo.opp1.gotoAndStop(4);
   challengeInfo.opp2.gotoAndStop(8);
   challengeInfo.opp3.gotoAndStop(14);
   challengeInfo.arena.gotoAndStop(7);
}
