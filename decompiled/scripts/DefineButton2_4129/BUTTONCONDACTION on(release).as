on(release){
   _root.playSoundOnce("menu","menu-press");
   challengeInfo.challengeID = 11;
   challengeInfo.challengeName.text = challengeInfo.challengeID + ". Royal Grumble Pt. 1";
   challengeInfo.challengeDescription.text = "Take command of Hank in a no-holds-barred free-for-all battle. No holds are barred because no holds were programmed into this game anyway.";
   challengeInfo.hero1.gotoAndStop(11);
   challengeInfo.hero2.gotoAndStop(14);
   challengeInfo.hero3.gotoAndStop(14);
   challengeInfo.opp1.gotoAndStop(8);
   challengeInfo.opp2.gotoAndStop(9);
   challengeInfo.opp3.gotoAndStop(6);
   challengeInfo.arena.gotoAndStop(10);
}
