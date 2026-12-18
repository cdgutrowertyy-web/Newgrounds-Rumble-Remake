on(release){
   _root.playSoundOnce("menu","menu-press");
   challengeInfo.challengeID = 2;
   challengeInfo.challengeName.text = challengeInfo.challengeID + ". Girl VS Boys";
   challengeInfo.challengeDescription.text = "Defeat three plum-smugglers using only Nene. You\'ll be knocking nuts in the pagoda, so use the teleporter to avoid getting flanked.";
   challengeInfo.hero1.gotoAndStop(4);
   challengeInfo.hero2.gotoAndStop(14);
   challengeInfo.hero3.gotoAndStop(14);
   challengeInfo.opp1.gotoAndStop(12);
   challengeInfo.opp2.gotoAndStop(12);
   challengeInfo.opp3.gotoAndStop(12);
   challengeInfo.arena.gotoAndStop(5);
}
