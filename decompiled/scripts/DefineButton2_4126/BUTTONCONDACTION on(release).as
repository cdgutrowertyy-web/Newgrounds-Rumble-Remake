on(release){
   _root.playSoundOnce("menu","menu-press");
   challengeInfo.challengeID = 8;
   challengeInfo.challengeName.text = challengeInfo.challengeID + ". Who Ya Gonna Call?";
   challengeInfo.challengeDescription.text = "The samurai is causing more carnage, this time in Piconjo Manor. It seems he\'s been joined in combat by the spirit of an ancestor. You won\'t be able to attack it, but if you can kill Samurai Asshole, the phantom will be dragged to Hell with him.";
   challengeInfo.hero1.gotoAndStop(1);
   challengeInfo.hero2.gotoAndStop(14);
   challengeInfo.hero3.gotoAndStop(14);
   challengeInfo.opp1.gotoAndStop(5);
   challengeInfo.opp2.gotoAndStop(14);
   challengeInfo.opp3.gotoAndStop(14);
   challengeInfo.arena.gotoAndStop(4);
}
