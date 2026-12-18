on(release){
   _root.playSoundOnce("menu","menu-press");
   challengeInfo.challengeID = 3;
   challengeInfo.challengeName.text = challengeInfo.challengeID + ". Noxious gases";
   challengeInfo.challengeDescription.text = "The meat locker is being sprayed for bugs, so your health will constantly decline while you fight. Your opponent, P-Bot, will be unaffected. It\'s a well known fact that robots don\'t breathe or piss.";
   challengeInfo.hero1.gotoAndStop(9);
   challengeInfo.hero2.gotoAndStop(14);
   challengeInfo.hero3.gotoAndStop(14);
   challengeInfo.opp1.gotoAndStop(3);
   challengeInfo.opp2.gotoAndStop(14);
   challengeInfo.opp3.gotoAndStop(14);
   challengeInfo.arena.gotoAndStop(8);
}
