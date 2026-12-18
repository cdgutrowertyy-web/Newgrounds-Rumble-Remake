function displayStory(storyID)
{
   survival.charName.text = charNames[storyID];
   survival.bigPortrait.gotoAndStop(storyID);
   if(storyID == 1)
   {
      survival.pro1.text = "Fast attacks overall";
      survival.pro2.text = "Versatile weapon pickup";
      survival.con1.text = "Short-range attacks";
      survival.con2.text = "Below-average health";
   }
   else if(storyID == 2)
   {
      survival.pro1.text = "High aerial attack damage";
      survival.pro2.text = "Above-average health";
      survival.con1.text = "Poor crouch attacks";
      survival.con2.text = "Short-range attacks overall";
   }
   else if(storyID == 3)
   {
      survival.pro1.text = "Excellent reach";
      survival.pro2.text = "Excellent juggles";
      survival.con1.text = "Slow attacks";
      survival.con2.text = "Large target";
   }
   else if(storyID == 4)
   {
      survival.pro1.text = "Strong attacks overall";
      survival.pro2.text = "High health";
      survival.con1.text = "Very slow air attacks";
      survival.con2.text = "Slow attacks overall";
   }
   else if(storyID == 5)
   {
      survival.pro1.text = "Strong attacks overall";
      survival.pro2.text = "Great reach";
      survival.con1.text = "Slow attacks overall";
      survival.con2.text = "Weak projectile";
   }
   else if(storyID == 6)
   {
      survival.pro1.text = "Incredible reach";
      survival.pro2.text = "Good damage";
      survival.con1.text = "Very slow";
      survival.con2.text = "Low health";
   }
   else if(storyID == 7)
   {
      survival.pro1.text = "Strong attacks overall";
      survival.pro2.text = "Good balance of traits";
      survival.con1.text = "Slow attacks overall";
      survival.con2.text = "Poor projectile";
   }
   else if(storyID == 8)
   {
      survival.pro1.text = "Some very powerful attacks";
      survival.pro2.text = "Some very stunning attacks";
      survival.con1.text = "Tricky precision attacks";
      survival.con2.text = "Somewhat slow";
   }
   else if(storyID == 9)
   {
      survival.pro1.text = "Wide attack range";
      survival.pro2.text = "Balance of power / speed";
      survival.con1.text = "Some slow & weak attacks";
      survival.con2.text = "Mediocre health";
   }
   else if(storyID == 10)
   {
      survival.pro1.text = "Always has fresh attacks";
      survival.pro2.text = "Balanced";
      survival.con1.text = "No projectile of his own";
      survival.con2.text = "Can\'t control transformation";
   }
   else if(storyID == 11)
   {
      survival.pro1.text = "consecutive parries = bonuses";
      survival.pro2.text = "Bidirectional crouch attacks";
      survival.con1.text = "Parries don\'t stun";
      survival.con2.text = "Overall slow";
   }
   else if(storyID == 13)
   {
      survival.pro1.text = "Very high hp";
      survival.pro2.text = "Long reach";
      survival.con1.text = "Slow recovery";
      survival.con2.text = "Spastic control";
   }
}
charNames = new Array();
charNames = ["","Alloy","Pico","P-Bot","Nene","S\'asshole","Salad Fingers","Piconjo","Tankman","Alien Hominid","Convict","Hank","Henchman","Fancy Pants"];
