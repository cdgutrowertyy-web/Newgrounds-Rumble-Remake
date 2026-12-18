on(release){
   _root.playSoundOnce("menu","menu-press");
   challengeInfo.challengeID = 6;
   challengeInfo.challengeName.text = challengeInfo.challengeID + ". Convict at Large";
   challengeInfo.challengeDescription.text = "Convict is on the loose and wreaking havoc in the portal. Take control of the wiley shapeshifter and see how much pain you can inflict on a 2-person opposition.";
   challengeInfo.hero1.gotoAndStop(10);
   challengeInfo.hero2.gotoAndStop(14);
   challengeInfo.hero3.gotoAndStop(14);
   challengeInfo.opp1.gotoAndStop(1);
   challengeInfo.opp2.gotoAndStop(5);
   challengeInfo.opp3.gotoAndStop(14);
   challengeInfo.arena.gotoAndStop(1);
}
