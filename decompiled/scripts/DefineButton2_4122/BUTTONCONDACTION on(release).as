on(release){
   _root.playSoundOnce("menu","menu-press");
   challengeInfo.challengeID = 4;
   challengeInfo.challengeName.text = challengeInfo.challengeID + ". Gunpoint Holdup in Little Korea";
   challengeInfo.challengeDescription.text = "Competitors from the local Wawa are trying to shut down Nene\'s convenience store, and they\'re packing seemingly endless ammunition. In an effort to get his willy wet, Pico is around to help out.";
   challengeInfo.hero1.gotoAndStop(4);
   challengeInfo.hero2.gotoAndStop(2);
   challengeInfo.hero3.gotoAndStop(14);
   challengeInfo.opp1.gotoAndStop(1);
   challengeInfo.opp2.gotoAndStop(9);
   challengeInfo.opp3.gotoAndStop(14);
   challengeInfo.arena.gotoAndStop(7);
}
