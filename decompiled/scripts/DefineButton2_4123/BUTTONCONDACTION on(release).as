on(release){
   _root.playSoundOnce("menu","menu-press");
   challengeInfo.challengeID = 5;
   challengeInfo.challengeName.text = challengeInfo.challengeID + ". Scrap Metal";
   challengeInfo.challengeDescription.text = "The junkyard is falling apart. Avoid earth-shaking explosions in a full-metal showdown between P-Bot and Alloy.";
   challengeInfo.hero1.gotoAndStop(3);
   challengeInfo.hero2.gotoAndStop(14);
   challengeInfo.hero3.gotoAndStop(14);
   challengeInfo.opp1.gotoAndStop(1);
   challengeInfo.opp2.gotoAndStop(14);
   challengeInfo.opp3.gotoAndStop(14);
   challengeInfo.arena.gotoAndStop(3);
}
